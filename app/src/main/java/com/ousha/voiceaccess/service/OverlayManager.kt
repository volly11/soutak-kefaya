package com.ousha.voiceaccess.service

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.PixelFormat
import android.graphics.Point
import android.graphics.RectF
import android.graphics.drawable.GradientDrawable
import android.os.Handler
import android.os.Looper
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView
import com.ousha.voiceaccess.data.SoutakPrefs
import kotlin.math.max

/**
 * OverlayManager — all on-screen drawing, PLAN §8.1 sizes.
 *
 * Everything is a WindowManager TYPE_ACCESSIBILITY_OVERLAY view: it draws
 * on top of other apps but never takes touch (FLAG_NOT_FOCUSABLE |
 * FLAG_NOT_TOUCHABLE). An accessibility service may add these overlays
 * without SYSTEM_ALERT_WINDOW — the overlay type is granted to the
 * service itself.
 *
 * Sizes (from the Voice Access layouts, PLAN §8.1):
 * - Number label: dot 12×9 dip, number text 6sp, 2 dip horizontal gap.
 * - Name label: point 20 dip wide.
 * - Feedback bar: animated dots 36×18, heard text 18sp single line,
 *   result text up to 8 lines, linear progress line, hint bubble below
 *   (triangle + rounded background, text 16sp).
 *
 * Grid (PLAN §4.4 / §5.2): sizes Smallest / Small / Medium / Large /
 * Largest, default Medium. DECISION (documented here, stage 3): Medium
 * = 4 columns × 6 rows = 24 numbered cells. Saying a cell number
 * subdivides that cell into the same cols×rows again (max depth 3);
 * at the deepest level the number taps the cell centre. «مربعات أكتر /
 * مربعات أقل» step one size up/down and re-render.
 */
class OverlayManager(private val context: Context) {

    companion object {
        /** Grid cell counts per size name (PLAN §5.2 order). */
        val GRID_SIZES = listOf("smallest", "small", "medium", "large", "largest")

        fun gridCellsFor(size: String): Pair<Int, Int> = when (size) {
            "smallest" -> 2 to 3
            "small" -> 3 to 4
            "large" -> 5 to 8
            "largest" -> 6 to 10
            else -> 4 to 6 // "medium" — the default (24 cells).
        }

        /** Max times a grid cell may be subdivided before a number taps it. */
        const val GRID_MAX_DEPTH = 3
    }

    private val windowManager =
        context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
    private val mainHandler = Handler(Looper.getMainLooper())
    private val density = context.resources.displayMetrics.density
    private val scaledDensity = context.resources.displayMetrics.scaledDensity

    private fun dp(v: Int): Int = (v * density + 0.5f).toInt()
    private fun sp(v: Float): Float = v * scaledDensity

    private fun prefs() =
        context.getSharedPreferences(SoutakPrefs.PREFS_NAME, Context.MODE_PRIVATE)

    // ---------- Number / label overlays ----------

    private val numberViews = ArrayList<View>()
    private val labelViews = ArrayList<View>()
    private val borderViews = ArrayList<View>()

    var numbersVisible: Boolean = false
        private set
    var labelsVisible: Boolean = false
        private set

    private fun overlayParams(x: Int, y: Int, w: Int, h: Int): WindowManager.LayoutParams =
        WindowManager.LayoutParams(
            w, h,
            WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            this.x = x
            this.y = y
        }

    private fun add(view: View, x: Int, y: Int, w: Int, h: Int) {
        try {
            windowManager.addView(view, overlayParams(x, y, w, h))
        } catch (e: Exception) {
            // Overlay already added / window gone — ignore.
        }
    }

    private fun remove(view: View) {
        try {
            windowManager.removeView(view)
        } catch (e: Exception) {
            // Not attached — ignore.
        }
    }

    private fun roundedBg(color: Int, radiusDp: Int = 4): GradientDrawable =
        GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            setColor(color)
            cornerRadius = dp(radiusDp).toFloat()
        }

    /** One number label: 12×9 dip dot + number text (6sp), 2 dip gap. */
    private fun numberLabelView(number: Int): View {
        val row = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            background = roundedBg(Color.argb(210, 0, 0, 0), 3)
            setPadding(dp(1), 0, dp(1), 0)
        }
        val dot = View(context).apply {
            background = roundedBg(Color.parseColor("#FFB300"), 2)
            layoutParams = LinearLayout.LayoutParams(dp(12), dp(9))
        }
        val text = TextView(context).apply {
            this.text = number.toString()
            setTextSize(TypedValue.COMPLEX_UNIT_PX, sp(6f))
            setTextColor(Color.WHITE)
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
            ).apply { marginStart = dp(2) }
        }
        row.addView(dot)
        row.addView(text)
        return row
    }

    /** One name label: point 20 dip wide, name text beside it. */
    private fun nameLabelView(name: String): View {
        val row = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            background = roundedBg(Color.argb(210, 33, 150, 243), 3)
            setPadding(dp(1), 0, dp(2), 0)
        }
        val dot = View(context).apply {
            background = roundedBg(Color.WHITE, 2)
            layoutParams = LinearLayout.LayoutParams(dp(20), dp(9))
        }
        val text = TextView(context).apply {
            this.text = name
            setTextSize(TypedValue.COMPLEX_UNIT_PX, sp(11f))
            setTextColor(Color.WHITE)
            maxLines = 1
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
            ).apply { marginStart = dp(2) }
        }
        row.addView(dot)
        row.addView(text)
        return row
    }

    private fun borderView(width: Int, height: Int): View = View(context).apply {
        background = GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            setStroke(dp(1), Color.parseColor("#80FFFFFF"))
            setColor(Color.TRANSPARENT)
        }
        layoutParams = ViewGroup.LayoutParams(width, height)
    }

    fun showNumbers(nodes: List<ScreenNode>) {
        mainHandler.post {
            hideNumbersLocked()
            val showBorders = prefs().getBoolean(SoutakPrefs.KEY_SHOW_BORDERS, false)
            for (n in nodes) {
                val v = numberLabelView(n.number)
                add(v, n.bounds.left, max(0, n.bounds.top), ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                numberViews.add(v)
                if (showBorders) {
                    val b = borderView(n.bounds.width(), n.bounds.height())
                    add(b, n.bounds.left, n.bounds.top, n.bounds.width(), n.bounds.height())
                    borderViews.add(b)
                }
            }
            numbersVisible = true
        }
    }

    fun hideNumbers() {
        mainHandler.post { hideNumbersLocked() }
    }

    private fun hideNumbersLocked() {
        for (v in numberViews) remove(v)
        numberViews.clear()
        for (v in borderViews) remove(v)
        borderViews.clear()
        numbersVisible = false
    }

    fun showLabels(nodes: List<ScreenNode>) {
        mainHandler.post {
            hideLabelsLocked()
            for (n in nodes) {
                val name = n.label()
                if (name.isEmpty()) continue
                val v = nameLabelView(name)
                add(v, n.bounds.left, max(0, n.bounds.top), ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                labelViews.add(v)
            }
            labelsVisible = true
        }
    }

    fun hideLabels() {
        mainHandler.post { hideLabelsLocked() }
    }

    private fun hideLabelsLocked() {
        for (v in labelViews) remove(v)
        labelViews.clear()
        labelsVisible = false
    }

    // ---------- Feedback bar ----------

    private var feedbackRoot: LinearLayout? = null
    private var dotsView: TextView? = null
    private var heardView: TextView? = null
    private var resultView: TextView? = null
    private var progressView: ProgressBar? = null
    private var hintContainer: LinearLayout? = null
    private var hintView: TextView? = null
    private var feedbackAdded = false

    private var dotsOn = false
    private var dotsStep = 0
    private val dotsRunnable = object : Runnable {
        override fun run() {
            if (!dotsOn) return
            dotsStep = (dotsStep + 1) % 4
            dotsView?.text = "●".repeat(dotsStep) + "○".repeat(3 - dotsStep)
            mainHandler.postDelayed(this, 350)
        }
    }

    private fun ensureFeedbackBar() {
        if (feedbackRoot != null) return
        val root = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            background = roundedBg(Color.argb(230, 20, 20, 20), 6)
            setPadding(dp(8), dp(6), dp(8), dp(6))
        }
        val topRow = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        // Animated dots 36×18 (three dots, animated by handler).
        dotsView = TextView(context).apply {
            text = "●○○"
            setTextSize(TypedValue.COMPLEX_UNIT_PX, sp(12f))
            setTextColor(Color.parseColor("#FFB300"))
            layoutParams = LinearLayout.LayoutParams(dp(36), dp(18))
        }
        // Heard text: 18sp, single line.
        heardView = TextView(context).apply {
            text = ""
            setTextSize(TypedValue.COMPLEX_UNIT_PX, sp(18f))
            setTextColor(Color.WHITE)
            maxLines = 1
            layoutParams = LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f
            )
        }
        topRow.addView(dotsView)
        topRow.addView(heardView)
        // Result text: up to 8 lines.
        resultView = TextView(context).apply {
            text = ""
            setTextSize(TypedValue.COMPLEX_UNIT_PX, sp(16f))
            setTextColor(Color.parseColor("#BDBDBD"))
            maxLines = 8
        }
        progressView = ProgressBar(context, null, android.R.attr.progressBarStyleHorizontal).apply {
            isIndeterminate = true
            visibility = View.GONE
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(4)
            )
        }
        // Hint bubble below the bar: triangle + rounded bg, text 16sp.
        hintContainer = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            visibility = View.GONE
        }
        val triangle = TriangleView(context).apply {
            layoutParams = LinearLayout.LayoutParams(dp(16), dp(8)).apply {
                marginStart = dp(16)
            }
        }
        hintView = TextView(context).apply {
            text = ""
            setTextSize(TypedValue.COMPLEX_UNIT_PX, sp(16f))
            setTextColor(Color.WHITE)
            background = roundedBg(Color.parseColor("#37474F"), 8)
            setPadding(dp(10), dp(6), dp(10), dp(6))
        }
        hintContainer!!.addView(triangle)
        hintContainer!!.addView(hintView)
        root.addView(topRow)
        root.addView(resultView)
        root.addView(progressView)
        root.addView(hintContainer)
        feedbackRoot = root
    }

    /** Small downward triangle for the hint bubble. */
    private class TriangleView(context: Context) : View(context) {
        private val paint = Paint().apply {
            color = Color.parseColor("#37474F")
            style = Paint.Style.FILL
            isAntiAlias = true
        }

        override fun onDraw(canvas: Canvas) {
            val w = width.toFloat()
            val h = height.toFloat()
            canvas.drawPath(
                android.graphics.Path().apply {
                    moveTo(0f, 0f)
                    lineTo(w, 0f)
                    lineTo(w / 2f, h)
                    close()
                },
                paint
            )
        }
    }

    private fun showFeedbackBarLocked() {
        ensureFeedbackBar()
        if (!feedbackAdded) {
            val metrics = context.resources.displayMetrics
            add(
                feedbackRoot!!, 0, 0,
                metrics.widthPixels, ViewGroup.LayoutParams.WRAP_CONTENT
            )
            feedbackAdded = true
        }
    }

    fun setHeard(text: String) {
        mainHandler.post {
            showFeedbackBarLocked()
            heardView?.text = text
            setListeningLocked(true)
        }
    }

    fun setResult(text: String) {
        mainHandler.post {
            showFeedbackBarLocked()
            resultView?.text = text
        }
    }

    fun setListening(active: Boolean) {
        mainHandler.post { setListeningLocked(active) }
    }

    private fun setListeningLocked(active: Boolean) {
        if (active) {
            if (!dotsOn) {
                dotsOn = true
                mainHandler.post(dotsRunnable)
            }
        } else {
            dotsOn = false
            mainHandler.removeCallbacks(dotsRunnable)
            dotsView?.text = "○○○"
        }
    }

    fun setProgress(show: Boolean) {
        mainHandler.post {
            progressView?.visibility = if (show) View.VISIBLE else View.GONE
        }
    }

    fun setHint(text: String) {
        mainHandler.post {
            showFeedbackBarLocked()
            hintView?.text = text
            hintContainer?.visibility = View.VISIBLE
        }
    }

    fun hideHint() {
        mainHandler.post { hintContainer?.visibility = View.GONE }
    }

    fun hideFeedbackBar() {
        mainHandler.post {
            setListeningLocked(false)
            feedbackRoot?.let { remove(it) }
            feedbackAdded = false
            feedbackRoot = null
            dotsView = null
            heardView = null
            resultView = null
            progressView = null
            hintContainer = null
            hintView = null
        }
    }

    // ---------- Focus frame (dictation target) ----------

    private var focusFrameView: View? = null

    /** Blue frame around the editable node being dictated into (PLAN §4.6). */
    fun showFocusFrame(node: ScreenNode) {
        mainHandler.post {
            hideFocusFrameLocked()
            val v = View(context).apply {
                background = GradientDrawable().apply {
                    shape = GradientDrawable.RECTANGLE
                    setStroke(dp(3), Color.parseColor("#2196F3"))
                    setColor(Color.TRANSPARENT)
                }
            }
            add(v, node.bounds.left, node.bounds.top, node.bounds.width(), node.bounds.height())
            focusFrameView = v
        }
    }

    fun hideFocusFrame() {
        mainHandler.post { hideFocusFrameLocked() }
    }

    private fun hideFocusFrameLocked() {
        focusFrameView?.let { remove(it) }
        focusFrameView = null
    }

    // ---------- Grid ----------

    private var gridView: GridOverlayView? = null
    private var gridAdded = false
    private var gridSizeName: String = "medium"

    val gridVisible: Boolean
        get() = gridAdded

    /** A grid cell view: draws lines + numbers over [origin]. */
    private inner class GridOverlayView(context: Context) : View(context) {
        var cols: Int = 4
        var rows: Int = 6
        var origin: RectF = RectF()
        var depth: Int = 0

        private val linePaint = Paint().apply {
            color = Color.argb(160, 255, 255, 255)
            strokeWidth = 1f
            style = Paint.Style.STROKE
        }
        private val fillPaint = Paint().apply {
            color = Color.argb(40, 0, 0, 0)
            style = Paint.Style.FILL
        }
        private val textPaint = Paint().apply {
            color = Color.WHITE
            textAlign = Paint.Align.CENTER
            isAntiAlias = true
            textSize = sp(14f)
            setShadowLayer(3f, 0f, 0f, Color.BLACK)
        }

        fun cellRect(n: Int): RectF? {
            if (n < 1 || n > cols * rows) return null
            val idx = n - 1
            val col = idx % cols
            val row = idx / cols
            val cw = origin.width() / cols
            val ch = origin.height() / rows
            return RectF(
                origin.left + col * cw,
                origin.top + row * ch,
                origin.left + (col + 1) * cw,
                origin.top + (row + 1) * ch
            )
        }

        override fun onDraw(canvas: Canvas) {
            canvas.drawRect(origin, fillPaint)
            val cw = origin.width() / cols
            val ch = origin.height() / rows
            for (c in 0..cols) {
                val x = origin.left + c * cw
                canvas.drawLine(x, origin.top, x, origin.bottom, linePaint)
            }
            for (r in 0..rows) {
                val y = origin.top + r * ch
                canvas.drawLine(origin.left, y, origin.right, y, linePaint)
            }
            var n = 1
            for (row in 0 until rows) {
                for (col in 0 until cols) {
                    val cx = origin.left + col * cw + cw / 2
                    val cy = origin.top + row * ch + ch / 2 + textPaint.textSize / 3
                    canvas.drawText(n.toString(), cx, cy, textPaint)
                    n++
                }
            }
        }
    }

    fun showGrid() {
        mainHandler.post {
            if (gridAdded) return@post
            gridSizeName = prefs().getString(SoutakPrefs.KEY_GRID_SIZE, "medium") ?: "medium"
            val (cols, rows) = gridCellsFor(gridSizeName)
            val metrics = context.resources.displayMetrics
            val view = GridOverlayView(context).apply {
                this.cols = cols
                this.rows = rows
                origin = RectF(0f, 0f, metrics.widthPixels.toFloat(), metrics.heightPixels.toFloat())
                depth = 0
            }
            gridView = view
            try {
                windowManager.addView(
                    view,
                    WindowManager.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                        WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                            WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                        PixelFormat.TRANSLUCENT
                    )
                )
                gridAdded = true
            } catch (e: Exception) {
                // Overlay failed — ignore.
            }
        }
    }

    fun hideGrid() {
        mainHandler.post { hideGridLocked() }
    }

    private fun hideGridLocked() {
        gridView?.let {
            try {
                windowManager.removeView(it)
            } catch (e: Exception) {
                // Not attached — ignore.
            }
        }
        gridView = null
        gridAdded = false
    }

    /** Step the grid size one notch (PLAN §5.2: smallest…largest). */
    fun changeGridSize(delta: Int): Boolean {
        val idx = GRID_SIZES.indexOf(gridSizeName).takeIf { it >= 0 } ?: 2
        val next = (idx + delta).coerceIn(0, GRID_SIZES.size - 1)
        if (next == idx && gridAdded) return false
        gridSizeName = GRID_SIZES[next]
        prefs().edit().putString(SoutakPrefs.KEY_GRID_SIZE, gridSizeName).apply()
        if (gridAdded) {
            val (cols, rows) = gridCellsFor(gridSizeName)
            gridView?.let {
                it.cols = cols
                it.rows = rows
                it.origin = RectF(
                    0f, 0f,
                    context.resources.displayMetrics.widthPixels.toFloat(),
                    context.resources.displayMetrics.heightPixels.toFloat()
                )
                it.depth = 0
                it.postInvalidate()
            }
        }
        return true
    }

    /** Subdivide cell [n] into the same cols×rows. False at max depth. */
    fun zoomGrid(n: Int): Boolean {
        val view = gridView ?: return false
        if (view.depth >= GRID_MAX_DEPTH) return false
        val cell = view.cellRect(n) ?: return false
        view.origin = cell
        view.depth++
        view.postInvalidate()
        return true
    }

    fun gridCellCenter(n: Int): Point? {
        val view = gridView ?: return null
        val cell = view.cellRect(n) ?: return null
        return Point(cell.centerX().toInt(), cell.centerY().toInt())
    }

    /** Remove every overlay this manager added. */
    fun hideAll() {
        mainHandler.post {
            hideNumbersLocked()
            hideLabelsLocked()
            hideGridLocked()
            hideFocusFrameLocked()
            setListeningLocked(false)
            feedbackRoot?.let { remove(it) }
            feedbackAdded = false
            feedbackRoot = null
        }
    }
}
