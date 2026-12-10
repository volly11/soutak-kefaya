package com.ousha.voiceaccess.data

import android.content.ContentValues
import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper
import com.ousha.voiceaccess.engine.LearnedEntry
import com.ousha.voiceaccess.engine.LearnedProvider
import com.ousha.voiceaccess.engine.PhonemeNormalizer
import org.json.JSONArray

/**
 * «علّم برنامج جديد» — التخزين المحلي للتعلمات (PLAN §9.2).
 *
 * قاعدة SQLite عادية (SQLiteOpenHelper — لا Room ولا KSP)، جدول واحد `alias`:
 * العبارة (label) ← الحزمة (packageName) ← صيغ الأصوات (forms) ← عدد مرات الاستخدام.
 * كل البيانات على التليفون فقط — لا تسجيل صوتي ولا اسم ولا أي بيانات بتطلع منه.
 *
 * اصطلاحات حقل packageName (غير حزم التطبيقات الحقيقية):
 * - "WAKE_BATAL" — كلمة التنبيه «يا بطل» (تسجيل الإعداد، forms = 3 صيغ بطيئة).
 * - "NUMBER:<n>" — كلمة رقم (مثلاً "NUMBER:7" للفظ «سبعة»)، forms = صيغة واحدة.
 * التعلمات ليها أولوية على السجل الثابت — ترتيب الأولوية نفسه عند المطابق
 * (RegistryMatcher)، المزوّد هنا بيرجّع القايمة بس.
 */
class TaughtStore(context: Context) :
    SQLiteOpenHelper(context.applicationContext, DATABASE_NAME, null, DATABASE_VERSION),
    LearnedProvider {

    data class TaughtRow(
        val id: Long,
        val label: String,
        val packageName: String,
        val forms: List<String>,
        val useCount: Int,
    )

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL(
            "CREATE TABLE $TABLE_ALIAS (" +
                "id INTEGER PRIMARY KEY AUTOINCREMENT, " +
                "label TEXT NOT NULL, " +
                "packageName TEXT NOT NULL, " +
                "forms TEXT NOT NULL, " +
                "useCount INTEGER NOT NULL DEFAULT 0)",
        )
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {
        // v1 — لا ترحيل بعد؛ لو اتغيّر المخطط مستقبلًا يتعمل ترحيل محافظ هنا.
        db.execSQL("DROP TABLE IF EXISTS $TABLE_ALIAS")
        onCreate(db)
    }

    /**
     * يحفظ تعليمًا جديدًا (أو يستبدل تعليمًا بنفس الاسم ونفس الحزمة).
     * @return id الصف الجديد.
     */
    fun save(label: String, packageName: String, forms: List<String>): Long {
        val cleanLabel = label.trim()
        require(cleanLabel.isNotEmpty()) { "label must not be empty" }
        require(forms.isNotEmpty()) { "forms must not be empty" }
        val db = writableDatabase
        db.delete(
            TABLE_ALIAS,
            "label = ? AND packageName = ?",
            arrayOf(cleanLabel, packageName),
        )
        val values = ContentValues().apply {
            put("label", cleanLabel)
            put("packageName", packageName)
            put("forms", formsToJson(forms))
            put("useCount", 0)
        }
        return db.insertOrThrow(TABLE_ALIAS, null, values)
    }

    /** يحدّث اسم وصيغ تعليم موجود (من شاشة «برامجي اللي علّمتها»). */
    fun update(id: Long, label: String, forms: List<String>): Int {
        val values = ContentValues().apply {
            put("label", label.trim())
            put("forms", formsToJson(forms))
        }
        return writableDatabase.update(TABLE_ALIAS, values, "id = ?", arrayOf(id.toString()))
    }

    /** يلاقي تعليمًا بصيغة أصوات مطبّعة (المطابق بيبعت الصيغة مطبّعة أصلًا). */
    fun findLearned(normalizedForm: String): LearnedEntry? {
        val target = PhonemeNormalizer.normalize(normalizedForm)
        for (row in allRows()) {
            if (row.forms.any { PhonemeNormalizer.normalize(it) == target }) {
                return LearnedEntry(row.label, row.packageName, row.forms)
            }
        }
        return null
    }

    /** كل التعلمات كمدخلات للمطابق (المتعلم أولًا). */
    fun allLearned(): List<LearnedEntry> =
        allRows().map { LearnedEntry(it.label, it.packageName, it.forms) }

    /** كل الصفوف مع الـ id وعدد الاستخدام — لشاشات الإدارة. */
    fun allRows(): List<TaughtRow> {
        val rows = mutableListOf<TaughtRow>()
        readableDatabase.query(
            TABLE_ALIAS,
            arrayOf("id", "label", "packageName", "forms", "useCount"),
            null, null, null, null,
            "useCount DESC, label ASC",
        ).use { cursor ->
            while (cursor.moveToNext()) {
                rows += TaughtRow(
                    id = cursor.getLong(0),
                    label = cursor.getString(1),
                    packageName = cursor.getString(2),
                    forms = jsonToForms(cursor.getString(3)),
                    useCount = cursor.getInt(4),
                )
            }
        }
        return rows
    }

    fun findById(id: Long): TaughtRow? = allRows().firstOrNull { it.id == id }

    /** يمسح تعليمًا. @return عدد الصفوف الممسوحة. */
    fun delete(id: Long): Int =
        writableDatabase.delete(TABLE_ALIAS, "id = ?", arrayOf(id.toString()))

    /** يزوّد عدّاد استخدام تعليم (بينده عليه المطابق لما الأمر يتنفذ). */
    fun incrementUse(id: Long) {
        writableDatabase.execSQL(
            "UPDATE $TABLE_ALIAS SET useCount = useCount + 1 WHERE id = ?",
            arrayOf(id),
        )
    }

    // LearnedProvider — المطابق بيقرأ التعلمات من هنا.
    override fun learnedForms(): List<LearnedEntry> = allLearned()

    private fun formsToJson(forms: List<String>): String {
        val array = JSONArray()
        for (form in forms) array.put(form)
        return array.toString()
    }

    private fun jsonToForms(json: String): List<String> {
        return try {
            val array = JSONArray(json)
            List(array.length()) { i -> array.getString(i) }
        } catch (_: Exception) {
            // صف قديم/تالف: اعتبر القيمة نفسها صيغة واحدة بدل ما نضيّع الصف.
            if (json.isBlank()) emptyList() else listOf(json)
        }
    }

    companion object {
        const val DATABASE_NAME = "soutak_taught.db"
        const val DATABASE_VERSION = 1
        const val TABLE_ALIAS = "alias"

        /** أمر كلمة التنبيه — قيمة packageName المحفوظة لتسجيل «يا بطل». */
        const val WAKE_COMMAND = "WAKE_BATAL"

        /** بادئة packageName لكلمات الأرقام، مثلاً "NUMBER:7" للفظ «سبعة». */
        const val NUMBER_COMMAND_PREFIX = "NUMBER:"
    }
}
