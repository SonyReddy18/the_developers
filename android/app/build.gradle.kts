import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// --- Load keystore properties (android/key.properties) ---
val keystorePropertiesFile = rootProject.file("android/key.properties")
val keystoreProperties = Properties()

if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

// Helper to safely get property with fallback
fun prop(name: String, fallback: String? = null): String? {
    return (keystoreProperties.getProperty(name)?.trim() 
            ?: (project.findProperty(name) as? String)?.trim()
            ?: fallback)
}


android {
    namespace = "com.the_developers_dcd"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.the_developers_dcd"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

 signingConfigs {
    create("release") {
        val storeFilePath = prop("storeFile")
        if (storeFilePath == null) {
            throw GradleException("⚠️ storeFile not defined in key.properties")
        }

        val fileRef = rootProject.file("android/$storeFilePath")
        if (!fileRef.exists()) {
            throw GradleException("⚠️ Keystore file not found at ${fileRef.path}")
        }

        storeFile = fileRef
        storePassword = prop("storePassword") ?: throw GradleException("storePassword missing")
        keyAlias = prop("keyAlias") ?: throw GradleException("keyAlias missing")
        keyPassword = prop("keyPassword") ?: storePassword

        println("🔑 Signing with keystore=${fileRef.path}, alias=$keyAlias")
    }
}



    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true

            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }

        getByName("debug") {
            // no special debug signing changes
        }
    }
}

flutter {
    source = "../.."
}
dependencies {
    implementation("com.google.android.play:core:1.10.3")
    implementation("com.google.android.play:core-ktx:1.8.1")
}
