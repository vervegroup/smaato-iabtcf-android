-keep class com.verve.iabtcf.** { *; }
-keepnames class com.verve.iabtcf.**

-dontshrink


-keep interface com.verve.iabtcf.** { *; }
-keepnames interface com.verve.iabtcf.**


-keep class com.verve.iabtcf.utils.FieldDefs$* {
    *;
}

-keepnames class com.verve.iabtcf.utils.FieldDefs$*


-keep class com.verve.iabtcf.utils.FieldDefs$LengthSupplierFunctionAdapter {
    <init>(com.verve.iabtcf.utils.FieldDefs$LengthSupplier);
    public java.lang.Integer apply(com.verve.iabtcf.utils.BitReader);
}

-keep class com.verve.iabtcf.utils.FieldDefs$OffsetSupplierFunctionAdapter {
    <init>(com.verve.iabtcf.utils.FieldDefs$OffsetSupplier);
    public java.lang.Integer apply(com.verve.iabtcf.utils.BitReader);
}

-keepnames class com.verve.iabtcf.utils.FieldDefs$LengthSupplierFunctionAdapter
-keepnames class com.verve.iabtcf.utils.FieldDefs$OffsetSupplierFunctionAdapter


-keep class com.verve.iabtcf.utils.FieldDefs$PptcCustomPurposesConsentSupplier { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$PptcCustomPurposesLiTransparencySupplier { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$V1PpcCustomPurposesBitfieldSupplier { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$OffsetSupplierNotSupported { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$OffsetSupplierConstant { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$OffsetSupplierFrom { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$OffsetSupplierFromPrevious { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$LengthSupplierConstant { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$PublisherRestrictionLengthSupplier { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$BitRangeFieldLengthSupplier { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$BitRangeFieldV1LengthSupplier { *; }
-keep class com.verve.iabtcf.utils.FieldDefs$MemoizingFunction { *; }


-keep interface com.verve.iabtcf.utils.FieldDefs$LengthSupplier { *; }
-keep interface com.verve.iabtcf.utils.FieldDefs$OffsetSupplier { *; }
-keep interface com.verve.iabtcf.utils.BitReaderFunction { *; }


-keep class * implements com.verve.iabtcf.utils.FieldDefs$LengthSupplier { *; }
-keep class * implements com.verve.iabtcf.utils.FieldDefs$OffsetSupplier { *; }
-keep class * implements com.verve.iabtcf.utils.BitReaderFunction { *; }
-keep class * implements java.util.function.Function { *; }


-keep class com.verve.iabtcf.utils.BitReader { *; }
-keep class com.verve.iabtcf.utils.BitReader$* { *; }


-keep class com.verve.iabtcf.decoder.** { *; }
-keep class com.verve.iabtcf.encoder.** { *; }
-keep class com.verve.iabtcf.extras.** { *; }


# Keep InnerClasses attributes (CRITICAL for API 21)
-keepattributes InnerClasses
-keepattributes EnclosingClass
-keepattributes EnclosingMethod

# Keep all annotations
-keepattributes *Annotation*
-keepattributes Exceptions
-keepattributes Signature

# Keep line numbers for better crash reports
-keepattributes SourceFile
-keepattributes LineNumberTable

# Keep local variable names for debugging
-keepattributes LocalVariableTable
-keepattributes LocalVariableTypeTable


-keepclasseswithmembernames class com.verve.iabtcf.** {
    <init>(...);
    <clinit>(...);
    *** *(...);
}


# Keep Android classes
-keep class android.** { *; }
-keep class androidx.** { *; }

# Don't warn about Android classes
-dontwarn android.**
-dontwarn androidx.**

# ============================================
# OPTIMIZATION SETTINGS
# ============================================

# Safe optimization settings for API 21
-optimizationpasses 5
-allowaccessmodification

# Conservative optimizations
-optimizations !method/inlining/short,! code/simplification/arithmetic,! field/*,!class/merging/*

# ============================================
# VERBOSE OUTPUT
# ============================================

# Print what's being kept/removed
-verbose
-printmapping proguard-mapping.txt
-printconfiguration proguard-config.txt

# Never obfuscate class names
-dontobfuscate

# Never optimize away code
-dontoptimize

# Keep everything in IABTCF package
-keeppackagenames com.verve.iabtcf.**