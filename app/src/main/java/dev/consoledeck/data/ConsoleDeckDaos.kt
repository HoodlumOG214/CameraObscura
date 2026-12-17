package dev.consoledeck.data

import androidx.room.Dao
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query
import kotlinx.coroutines.flow.Flow

@Dao
interface GameTitleDao {
    @Query("SELECT * FROM game_titles ORDER BY sort_order ASC, id ASC")
    fun observeAll(): Flow<List<GameTitleEntity>>

    @Query("SELECT * FROM game_titles WHERE id = :id LIMIT 1")
    suspend fun getById(id: String): GameTitleEntity?

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun upsert(title: GameTitleEntity)

    @Query("UPDATE game_titles SET last_played_at = :timestamp, updated_at = :timestamp WHERE id = :id")
    suspend fun markPlayed(id: String, timestamp: Long)
}

@Dao
interface ProfileDao {
    @Query("SELECT * FROM graphics_profiles WHERE game_id = :gameId")
    suspend fun getGraphics(gameId: String): GraphicsProfileEntity?

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun upsertGraphics(profile: GraphicsProfileEntity)

    @Query("SELECT * FROM controls_profiles WHERE game_id = :gameId")
    suspend fun getControls(gameId: String): ControlsProfileEntity?

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun upsertControls(profile: ControlsProfileEntity)

    @Query("SELECT * FROM audio_profiles WHERE game_id = :gameId")
    suspend fun getAudio(gameId: String): AudioProfileEntity?

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun upsertAudio(profile: AudioProfileEntity)
}

@Dao
interface ExitLogDao {
    @Insert
    suspend fun insert(entry: ExitLogEntity)

    @Query("SELECT * FROM exit_logs ORDER BY occurred_at DESC LIMIT :limit")
    suspend fun recent(limit: Int = 50): List<ExitLogEntity>
}
