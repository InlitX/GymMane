package com.gymmane.app

import android.app.Application
import com.gymmane.app.data.local.GymDatabase
import com.gymmane.app.data.preferences.UserPrefsRepository
import com.gymmane.app.data.repository.GymRepository

class GymManeApp : Application() {
    val database: GymDatabase by lazy { GymDatabase.getInstance(this) }
    val prefsRepository: UserPrefsRepository by lazy { UserPrefsRepository(this) }
    val repository: GymRepository by lazy { GymRepository(this, database, prefsRepository) }
}
