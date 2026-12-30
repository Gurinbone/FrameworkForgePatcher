plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

val generatedAssetsDir = layout.buildDirectory.dir("generated/ff_payload_assets")
val smaliCli by configurations.creating

android {
    namespace = "com.frameworkforge.patcher"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.frameworkforge.patcher"
        minSdk = 26
        targetSdk = 35
        versionCode = 213
        versionName = "2.1.3"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        debug {
            isMinifyEnabled = false
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildFeatures {
        viewBinding = true
    }

    testOptions {
        unitTests.all {
            it.testLogging {
                exceptionFormat = org.gradle.api.tasks.testing.logging.TestExceptionFormat.FULL
            }
        }
    }

    packaging {
        resources {
            excludes += setOf(
                "META-INF/AL2.0",
                "META-INF/LGPL2.1",
                "META-INF/DEPENDENCIES",
                "META-INF/LICENSE",
                "META-INF/LICENSE.txt",
                "META-INF/NOTICE",
                "META-INF/NOTICE.txt",
                "META-INF/*.kotlin_module"
            )
        }
    }

    sourceSets {
        getByName("main") {
            assets.srcDir(generatedAssetsDir)
        }
    }

    testOptions {
        unitTests.isReturnDefaultValues = true
    }
}

dependencies {
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.appcompat:appcompat:1.7.0")
    implementation("com.google.android.material:material:1.12.0")
    implementation("androidx.activity:activity-ktx:1.9.3")
    implementation("androidx.lifecycle:lifecycle-runtime-ktx:2.8.7")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.9.0")

    // Pure-Java DEX / Smali / ARSC engines (zero native binaries, zero aapt2)
    implementation("com.android.tools.smali:smali-dexlib2:3.0.10")
    implementation("com.android.tools.smali:smali-baksmali:3.0.10")
    implementation("com.android.tools.smali:smali:3.0.10")
    implementation("io.github.reandroid:ARSCLib:1.4.0")

    smaliCli("com.android.tools.smali:smali:3.0.10")

    testImplementation("junit:junit:4.13.2")
}

fun sanitizeSmaliTree(srcDir: File, dstDir: File) {
    val constHigh16Re = Regex("""const/high16\s+([vp]\d+),\s*([^\s]+)""")
    dstDir.deleteRecursively()
    dstDir.mkdirs()
    srcDir.walkTopDown().filter { it.isFile && it.extension == "smali" }.forEach { sf ->
        val rel = sf.relativeTo(srcDir)
        val out = File(dstDir, rel.path)
        out.parentFile.mkdirs()
        var txt = sf.readText(Charsets.UTF_8)
        if (txt.contains("\\u002d")) {
            txt = txt.replace("\\u002d", "-")
        }
        txt = constHigh16Re.replace(txt) { m ->
            val arg = m.groupValues[2]
            if (arg.startsWith("0x") || arg.startsWith("-0x") || arg.contains("x")) {
                m.value
            } else {
                val parsed = arg.toIntOrNull()
                if (parsed != null) {
                    "const/high16 ${m.groupValues[1]}, 0x${String.format("%04x", parsed)}0000"
                } else {
                    m.value
                }
            }
        }
        out.writeText(txt, Charsets.UTF_8)
    }
}

val syncFrameworkForgePayloads by tasks.registering {
    val repoRoot = rootProject.projectDir.parentFile
    val payloadRootProvider = generatedAssetsDir.map { it.dir("payload").asFile }
    val sanitizedRootProvider = layout.buildDirectory.dir("tmp/ff_smali_sanitized").map { it.asFile }

    inputs.dir(File(repoRoot, "spoof/bin"))
    inputs.dir(File(repoRoot, "spoof/prebuilt"))
    inputs.dir(File(repoRoot, "spoof/smali"))
    inputs.dir(File(repoRoot, "notif/smali"))
    inputs.dir(File(repoRoot, "teesim"))
    inputs.dir(File(repoRoot, "patcher/prebuilt"))
    inputs.files(
        File(repoRoot, "doc/ROM_INTEGRATION_GUIDE_bahasa.md"),
        File(repoRoot, "doc/ROM_INTEGRATION_GUIDE_eng.md")
    )
    outputs.dir(generatedAssetsDir)

    doLast {
        val payloadRoot = payloadRootProvider.get()
        payloadRoot.deleteRecursively()
        payloadRoot.mkdirs()

        fun copyAsset(srcRel: String, dstRel: String) {
            val src = File(repoRoot, srcRel)
            require(src.isFile) { "Missing FrameworkForge payload asset: ${src.absolutePath}" }
            val dst = File(payloadRoot, dstRel)
            dst.parentFile.mkdirs()
            src.copyTo(dst, overwrite = true)
        }

        fun copyDir(srcRel: String, dstRel: String) {
            val srcDir = File(repoRoot, srcRel)
            require(srcDir.isDirectory) { "Missing FrameworkForge payload dir: ${srcDir.absolutePath}" }
            srcDir.listFiles()?.filter { it.isFile }?.sortedBy { it.name }?.forEach { f ->
                val dst = File(payloadRoot, "$dstRel/${f.name}")
                dst.parentFile.mkdirs()
                f.copyTo(dst, overwrite = true)
            }
        }

        // Core spoof payloads
        copyAsset("spoof/bin/classes.dex", "spoof/classes.dex")
        copyAsset("spoof/bin/services_keybox_vault.dex", "spoof/services_keybox_vault.dex")
        copyAsset("spoof/prebuilt/libnativespoof.so", "spoof/libnativespoof.so")

        // Core CN notif hook smali
        copyAsset("notif/smali/com/miui/server/notiffix/CnNotifFixHook.smali", "notif/CnNotifFixHook.smali")

        // Native TEESimulator-RS & BootProps payloads
        copyDir("teesim/prebuilt", "teesim/prebuilt")
        copyDir("teesim/scripts", "teesim/scripts")
        copyDir("teesim/init", "teesim/init")
        copyDir("teesim/config", "teesim/config")
        copyDir("teesim/selinux", "teesim/selinux")

        // TWRP helper & native integration guides
        copyAsset("patcher/prebuilt/ff_keycheck", "prebuilt/ff_keycheck")
        copyAsset("doc/ROM_INTEGRATION_GUIDE_bahasa.md", "doc/ROM_INTEGRATION_GUIDE_bahasa.md")
        copyAsset("doc/ROM_INTEGRATION_GUIDE_eng.md", "doc/ROM_INTEGRATION_GUIDE_eng.md")

        // Pre-assemble Settings.apk UI fragments into standalone DEX payloads
        val sanitizedRoot = sanitizedRootProvider.get()
        val spoofSan = File(sanitizedRoot, "spoof")
        val notifSan = File(sanitizedRoot, "notif")

        sanitizeSmaliTree(
            File(repoRoot, "spoof/smali/com/android/settings/spoof"),
            File(spoofSan, "com/android/settings/spoof")
        )
        sanitizeSmaliTree(
            File(repoRoot, "notif/smali/com/android/settings/notiffix"),
            File(notifSan, "com/android/settings/notiffix")
        )

        val spoofDexOut = File(payloadRoot, "spoof/spoof_settings_ui.dex").apply { parentFile.mkdirs() }
        val notifDexOut = File(payloadRoot, "notif/notif_settings_ui.dex").apply { parentFile.mkdirs() }

        project.javaexec {
            classpath = smaliCli
            mainClass.set("com.android.tools.smali.smali.Main")
            args("a", "-a", "30", "-o", spoofDexOut.absolutePath, spoofSan.absolutePath)
        }
        project.javaexec {
            classpath = smaliCli
            mainClass.set("com.android.tools.smali.smali.Main")
            args("a", "-a", "30", "-o", notifDexOut.absolutePath, notifSan.absolutePath)
        }
        require(spoofDexOut.isFile && spoofDexOut.length() > 0L) { "Failed to assemble spoof_settings_ui.dex" }
        require(notifDexOut.isFile && notifDexOut.length() > 0L) { "Failed to assemble notif_settings_ui.dex" }
    }
}

tasks.named("preBuild") {
    dependsOn(syncFrameworkForgePayloads)
}
