package dev.consoledeck.data

import androidx.room.ColumnInfo
import androidx.room.Entity
import androidx.room.ForeignKey
import androidx.room.Index
import androidx.room.PrimaryKey

@Entity(
    tableName = "game_titles",
    indices = [
        Index(value = ["folder_name"], unique = true),
        Index(value = ["sort_order", "id"], name = "idx_game_titles_sort")
    ]
)
data class GameTitleEntity(
    @PrimaryKey val id: String,
    val title: String,
    val subtitle: String = "",
    @ColumnInfo(name = "folder_name") val folderName: String,
    @ColumnInfo(name = "expected_sha1") val expectedSha1: String? = null,
    @ColumnInfo(name = "media_tree_uri") val mediaTreeUri: String? = null,
    @ColumnInfo(name = "cover_asset_key") val coverAssetKey: String = "default_cover",
    @ColumnInfo(name = "sort_order") val sortOrder: Int = 0,
    @ColumnInfo(name = "last_played_at") val lastPlayedAt: Long? = null,
    @ColumnInfo(name = "created_at") val createdAt: Long,
    @ColumnInfo(name = "updated_at") val updatedAt: Long
)

@Entity(tableName = "app_preferences")
data class AppPreferenceEntity(
    @PrimaryKey @ColumnInfo(name = "pref_key") val prefKey: String,
    @ColumnInfo(name = "value_type") val valueType: String, // boolean | integer | real | text
    @ColumnInfo(name = "value_text") val valueText: String,
    @ColumnInfo(name = "updated_at") val updatedAt: Long
)

@Entity(
    tableName = "graphics_profiles",
    foreignKeys = [
        ForeignKey(
            entity = GameTitleEntity::class,
            parentColumns = ["id"],
            childColumns = ["game_id"],
            onDelete = ForeignKey.CASCADE
        )
    ]
)
data class GraphicsProfileEntity(
    @PrimaryKey @ColumnInfo(name = "game_id") val gameId: String,
    @ColumnInfo(name = "render_percent") val renderPercent: Int = 70,
    @ColumnInfo(name = "aa_mode") val aaMode: Int = 0,
    @ColumnInfo(name = "aniso_level") val anisoLevel: Int = 0,
    @ColumnInfo(name = "upscaler_enabled") val upscalerEnabled: Boolean = false,
    val sharpness: Float = 0.5f,
    @ColumnInfo(name = "fps_cap_60") val fpsCap60: Boolean = false,
    @ColumnInfo(name = "frameskip_mode") val frameskipMode: Int = 0,
    @ColumnInfo(name = "camera_mode") val cameraMode: Int = 0,
    @ColumnInfo(name = "aspect_mode") val aspectMode: Int = 2,
    @ColumnInfo(name = "vsync_enabled") val vsyncEnabled: Boolean = false,
    @ColumnInfo(name = "fps_counter_enabled") val fpsCounterEnabled: Boolean = false,
    val gamma: Float = 1.0f,
    @ColumnInfo(name = "updated_at") val updatedAt: Long
)

@Entity(
    tableName = "controls_profiles",
    foreignKeys = [
        ForeignKey(
            entity = GameTitleEntity::class,
            parentColumns = ["id"],
            childColumns = ["game_id"],
            onDelete = ForeignKey.CASCADE
        )
    ]
)
data class ControlsProfileEntity(
    @PrimaryKey @ColumnInfo(name = "game_id") val gameId: String,
    @ColumnInfo(name = "touch_mode") val touchMode: Int = 0,
    @ColumnInfo(name = "touch_opacity") val touchOpacity: Float = 0.65f,
    @ColumnInfo(name = "touch_style") val touchStyle: Int = 0,
    @ColumnInfo(name = "stick_floating") val stickFloating: Boolean = false,
    @ColumnInfo(name = "toggle_run") val toggleRun: Boolean = false,
    @ColumnInfo(name = "look_sensitivity") val lookSensitivity: Float = 1.3f,
    @ColumnInfo(name = "gyro_enabled") val gyroEnabled: Boolean = false,
    @ColumnInfo(name = "gyro_sensitivity") val gyroSensitivity: Float = 1.2f,
    @ColumnInfo(name = "rumble_enabled") val rumbleEnabled: Boolean = true,
    @ColumnInfo(name = "updated_at") val updatedAt: Long
)

@Entity(
    tableName = "audio_profiles",
    foreignKeys = [
        ForeignKey(
            entity = GameTitleEntity::class,
            parentColumns = ["id"],
            childColumns = ["game_id"],
            onDelete = ForeignKey.CASCADE
        )
    ]
)
data class AudioProfileEntity(
    @PrimaryKey @ColumnInfo(name = "game_id") val gameId: String,
    val volume: Float = 1.0f,
    @ColumnInfo(name = "output_mode") val outputMode: Int = 0,
    val muted: Boolean = false,
    @ColumnInfo(name = "updated_at") val updatedAt: Long
)

@Entity(
    tableName = "exit_logs",
    foreignKeys = [
        ForeignKey(
            entity = GameTitleEntity::class,
            parentColumns = ["id"],
            childColumns = ["game_id"],
            onDelete = ForeignKey.SET_NULL
        )
    ],
    indices = [
        Index(value = ["game_id", "occurred_at"], name = "idx_exit_logs_game_time")
    ]
)
data class ExitLogEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    @ColumnInfo(name = "game_id") val gameId: String? = null,
    @ColumnInfo(name = "process_name") val processName: String,
    @ColumnInfo(name = "exit_reason") val exitReason: Int,
    @ColumnInfo(name = "exit_status") val exitStatus: Int,
    val importance: Int,
    @ColumnInfo(name = "pss_mb") val pssMb: Float = 0f,
    @ColumnInfo(name = "rss_mb") val rssMb: Float = 0f,
    val description: String? = null,
    @ColumnInfo(name = "log_file_path") val logFilePath: String? = null,
    @ColumnInfo(name = "occurred_at") val occurredAt: Long
)
