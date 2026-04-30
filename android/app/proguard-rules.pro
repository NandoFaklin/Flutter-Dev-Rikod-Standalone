# Flutter default keep rules
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }

# Google Mobile Ads SDK
-keep class com.google.android.gms.ads.** { *; }
-dontwarn com.google.android.gms.**

# Play Core (deferred components)
-keep class com.google.android.play.core.** { *; }
-keep class io.flutter.embedding.android.FlutterPlayStoreSplitApplication { *; }
-keep class io.flutter.embedding.engine.deferredcomponents.** { *; }
-dontwarn com.google.android.play.core.**

# Google Sign In & Firebase Auth
-keep class com.google.android.gms.auth.api.signin.** { *; }
-keep class com.google.android.gms.common.api.** { *; }
-keep class com.google.firebase.auth.** { *; }

# Agar nama field JSON tetap sama (Penting untuk API)
-keepclassmembers class * {
  @com.google.gson.annotations.SerializedName <fields>;
}

# Melindungi folder model Anda agar tidak di-obfuscate
-keep class com.coedev.rikod_dev.data.model.** { *; }
-keep class com.coedev.rikod_dev.data.model.auth.** { *; }
-keep class com.coedev.rikod_dev.data.model.rikod.** { *; }
