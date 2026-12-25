package dev.consoledeck.data

import android.content.Context
import androidx.room.Database
import androidx.room.Room
import androidx.room.RoomDatabase

@Database(
    entities = [
        GameTitleEntity::class,
        AppPreferenceEntity::class,
        GraphicsProfileEntity::class,
        ControlsProfileEntity::class,
        AudioProfileEntity::class,
        ExitLogEntity::class
    ],
    version = 1,
    exportSchema = true
)
abstract class ConsoleDeckDatabase : RoomDatabase() {
    abstract fun gameTitleDao(): GameTitleDao
    abstract fun profileDao(): ProfileDao
    abstract fun exitLogDao(): ExitLogDao

    companion object {
        @Volatile private var instance: ConsoleDeckDatabase? = null

        fun get(context: Context): ConsoleDeckDatabase =
            instance ?: synchronized(this) {
                instance ?: Room.databaseBuilder(
                    context.applicationContext,
                    ConsoleDeckDatabase::class.java,
                    "consoledeck.db"
                )
                    // Required because GameActivity runs in the isolated :game process
                    .enableMultiInstanceInvalidation()
                    .build()
                    .also { instance = it }
            }
    }
}
