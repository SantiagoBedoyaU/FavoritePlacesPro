package org.example.favoriteplacepro.android

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform