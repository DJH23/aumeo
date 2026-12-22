package io.github.djh23.aumeo

import org.json.JSONArray
import org.json.JSONObject

private val FLAT = List(Eq.BANDS.size) { 0f }

/** [number] is what the device calls this profile. It is null if it was edited since it was sent. */
data class Profile(
    val id: Long,
    val name: String,
    val left: List<Float> = FLAT,
    val right: List<Float> = FLAT,
    val number: Long? = null,
    /** Turn everything else down instead of boosting. */
    val avoidDistortion: Boolean = false,
    /** Above 0, the left ear is this many dB quieter. Below 0, the right ear is. */
    val balance: Float = 0f,
    /** Whether the 50 Hz and 16 kHz bands are used. Their gains are kept while they are off. */
    val extraBands: Boolean = false,
    val extraLeft: List<Float> = listOf(0f, 0f),
    val extraRight: List<Float> = listOf(0f, 0f),
    /** Whether music arrives by cable instead of Bluetooth. */
    val cable: Boolean = false,
) {
    /** The gains in all of [Eq.ALL_BANDS], used or not. */
    fun allBands(rightEar: Boolean): List<Float> {
        val (low, high) = if (rightEar) extraRight else extraLeft
        return listOf(low) + (if (rightEar) right else left) + high
    }

    /** The gains to send. */
    fun used(rightEar: Boolean) = if (extraBands) allBands(rightEar) else if (rightEar) right else left
}

object Profiles {
    fun toJson(profiles: List<Profile>): String = JSONArray(profiles.map {
        JSONObject().put("id", it.id).put("name", it.name)
            .put("left", JSONArray(it.left.map(Float::toDouble)))
            .put("right", JSONArray(it.right.map(Float::toDouble)))
            .put("number", it.number ?: JSONObject.NULL)
            .put("avoidDistortion", it.avoidDistortion).put("balance", it.balance.toDouble())
            .put("extraBands", it.extraBands).put("cable", it.cable)
            .put("extraLeft", JSONArray(it.extraLeft.map(Float::toDouble)))
            .put("extraRight", JSONArray(it.extraRight.map(Float::toDouble)))
    }).toString()

    fun fromJson(text: String): List<Profile> {
        val all = JSONArray(text)
        return List(all.length()) { i ->
            val item = all.getJSONObject(i)
            Profile(
                item.getLong("id"), item.getString("name"),
                gains(item.getJSONArray("left")), gains(item.getJSONArray("right")),
                // Before version 0.6 the bands were sent at the wrong frequencies, so it needs sending again.
                if (item.isNull("number") || !item.has("cable")) null else item.getLong("number"),
                item.optBoolean("avoidDistortion"),
                item.optDouble("balance", 0.0).toFloat(),
                item.optBoolean("extraBands"), extra(item, "extraLeft"), extra(item, "extraRight"),
                item.optBoolean("cable"),
            )
        }
    }

    fun toJson(result: HearingResult): String = JSONObject()
        .put("left", JSONArray(result.left.map { it ?: JSONObject.NULL }))
        .put("right", JSONArray(result.right.map { it ?: JSONObject.NULL }))
        .put("reliable", result.reliable)
        .put("headphones", if (result.headphones.builtIn) result.headphones.id else json(result.headphones))
        .toString()

    fun headphonesToJson(all: List<Headphones>): String = JSONArray(all.map(::json)).toString()

    fun headphonesFromJson(text: String): List<Headphones> {
        val all = JSONArray(text)
        return List(all.length()) { headphones(all.getJSONObject(it)) }
    }

    private fun json(phones: Headphones) = JSONObject().put("id", phones.id).put("label", phones.label)
        .put("hardToDrive", phones.hardToDrive).put("expected", JSONArray(phones.expected))
        .put("tuning", JSONArray(phones.tuning.map(Float::toDouble)))

    private fun headphones(item: JSONObject): Headphones {
        val expected = item.getJSONArray("expected")
        require(expected.length() == Eq.BANDS.size) { "Wrong number of bands" }
        return Headphones(
            item.getString("id"), item.getString("label"), item.getBoolean("hardToDrive"),
            List(expected.length(), expected::getInt), gains(item.getJSONArray("tuning")),
        )
    }

    fun resultFromJson(text: String): HearingResult {
        val item = JSONObject(text)
        fun levels(name: String): List<Int?> {
            val array = item.getJSONArray(name)
            require(array.length() == Eq.BANDS.size) { "Wrong number of bands" }
            return List(array.length()) { if (array.isNull(it)) null else array.getInt(it) }
        }
        return HearingResult(
            levels("left"), levels("right"), item.getBoolean("reliable"),
            item.optJSONObject("headphones")?.let(::headphones)
                ?: Headphones.BUILT_IN.first { it.id == item.getString("headphones") },
        )
    }

    /** Profiles from before version 0.5 do not have these. */
    private fun extra(item: JSONObject, name: String): List<Float> {
        val array = item.optJSONArray(name) ?: return listOf(0f, 0f)
        require(array.length() == 2) { "Wrong number of extra bands" }
        return List(2) { array.getDouble(it).toFloat() }
    }

    private fun gains(array: JSONArray): List<Float> {
        require(array.length() == Eq.BANDS.size) { "Wrong number of bands" }
        return List(array.length()) { array.getDouble(it).toFloat() }
    }
}
