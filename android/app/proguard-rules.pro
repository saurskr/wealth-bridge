# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# --- WealthBridge release rules ---
# Keep stack traces readable in Play Console (upload the mapping file with the bundle).
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Capacitor bridge: plugins and JS-callable methods are found by reflection/annotations.
-keep class com.getcapacitor.** { *; }
-keep @com.getcapacitor.annotation.CapacitorPlugin public class * { @com.getcapacitor.annotation.PluginMethod public <methods>; }
-keep class app.saurskr.wealthbridge.** { *; }
-keepattributes *Annotation*,JavascriptInterface
-keepclassmembers class * { @android.webkit.JavascriptInterface <methods>; }

# Cordova plugin shims bundled with Capacitor
-keep class org.apache.cordova.** { *; }
-dontwarn org.apache.cordova.**
