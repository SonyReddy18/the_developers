# Flutter keep rules
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.view.** { *; }

-keep class * implements io.flutter.embedding.engine.plugins.FlutterPlugin { *; }
-keep class * implements io.flutter.plugin.common.PluginRegistry$PluginRegistrantCallback { *; }

-keepclassmembers class * implements android.os.Parcelable {
  public static final ** CREATOR;
}

-keepclasseswithmembers class * { native <methods>; }
-keepclassmembers enum * { public static **[] values(); public static ** valueOf(java.lang.String); }
-keep class kotlin.Metadata { *; }

-keep @androidx.annotation.Keep class *
-keepclassmembers class * { @androidx.annotation.Keep *; }

-keepattributes Signature, *Annotation*, InnerClasses, EnclosingMethod, SourceFile, LineNumberTable
-dontwarn kotlin.Unit
-dontwarn okio.**
-dontwarn javax.annotation.**

# Prevent R8 from removing Play Core split install classes
-keep class com.google.android.play.** { *; }
-dontwarn com.google.android.play.**