# Keep Android Browser Helper classes
-keep class com.google.androidbrowserhelper.** { *; }
-keepclasseswithmembernames class com.google.androidbrowserhelper.** { *; }

# Keep application classes
-keep class net.lefil.radio.** { *; }

# Keep R classes
-keepclassmembers class **.R$* {
    public static <fields>;
}
