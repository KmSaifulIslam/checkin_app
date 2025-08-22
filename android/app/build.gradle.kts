plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.checkin_app"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.example.checkin_app"
        minSdk = 23
        targetSdk = 33
        versionCode = 1
        versionName = "1.0.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11  // Set Java compatibility
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"  // Set JVM target to 11
    }

    buildTypes {
        release {
            // Configure signing config for release builds
            signingConfig = signingConfigs.getByName("debug")  // Modify for actual release key
        }
    }
}

dependencies {
    implementation("com.android.support:appcompat-v7:28.0.0") // Update with latest support library if needed
    implementation("com.google.firebase:firebase-auth:21.0.1") // Firebase Auth dependency
    implementation("com.google.firebase:firebase-firestore:24.2.0") // Firebase Firestore dependency (if needed)
    implementation("com.google.firebase:firebase-analytics:21.1.0") // Firebase Analytics (optional)

    // Kotlin Standard Library
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.6.21")

    // Google Play services for Firebase
    implementation("com.google.android.gms:play-services-auth:20.2.0")

    // Firebase BOM for automatic dependency version management (Recommended for Firebase dependencies)
    implementation(platform("com.google.firebase:firebase-bom:31.0.0"))
}

flutter {
    source = "../.."  // Path to your Flutter project
}
