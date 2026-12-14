# ============================================
# Keep public API
# ============================================
-keep public class com.verve.iabtcf.decoder.** { public *; }
-keep public interface com.verve.iabtcf.** { *; }

# ============================================
# API 21-23 compatibility: Inner class rules
# ============================================

-keep class com.verve.iabtcf.utils.FieldDefs { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$* { *; }
-keep class com.verve.iabtcf.utils.BitReader { *; }
-keep class com.verve.iabtcf.utils.BitReader$* { *; }
-keep class com.verve.iabtcf.utils.BitReaderFunction { *; }
-keep class com.verve.iabtcf.utils.LengthOffsetCache { *; }

# Keep the inner class ↔ enclosing class relationship metadata
-keepattributes InnerClasses, EnclosingMethod

# Keep annotations and signatures for reflection
-keepattributes *Annotation*, Signature, Exceptions