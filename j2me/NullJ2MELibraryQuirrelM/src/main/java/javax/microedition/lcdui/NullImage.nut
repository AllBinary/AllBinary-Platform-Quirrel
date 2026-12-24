/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package javax.microedition.lcdui

::NullImage <- class(::JObject) {
    static jclassname = "NullImage";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullImage"];

    function initFields_NullImage() {
    }

    function jinit_NullImage_0() {
        if (::NullImage.jclinitstate[0] != 3) ::jclinit(::NullImage);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullImage();
        return this;
    }
    function staticGet_NULL_IMAGE_ARRAY() {
        if (::NullImage.jclinitstate[0] != 3) {
            ::jclinit(::NullImage);
            if (!("NullImage.NULL_IMAGE_ARRAY" in ::jstatic)) {
                ::jstatic["NullImage.NULL_IMAGE_ARRAY"] <- null;
                ::jstatic["NullImage.NULL_IMAGE_ARRAY"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["NullImage.NULL_IMAGE_ARRAY"];
    }
    function staticSet_NULL_IMAGE_ARRAY(value) {
        if (::NullImage.jclinitstate[0] != 3) ::jclinit(::NullImage);
        ::jstatic["NullImage.NULL_IMAGE_ARRAY"] <- value;
        return value;
    };
    function staticGet_NULL_IMAGE() {
        if (::NullImage.jclinitstate[0] != 3) {
            ::jclinit(::NullImage);
            if (!("NullImage.NULL_IMAGE" in ::jstatic)) {
                ::jstatic["NullImage.NULL_IMAGE"] <- null;
                ::jstatic["NullImage.NULL_IMAGE"] <- ::Image().jinit_Image_0();
            }
        }
        return ::jstatic["NullImage.NULL_IMAGE"];
    }
    function staticSet_NULL_IMAGE(value) {
        if (::NullImage.jclinitstate[0] != 3) ::jclinit(::NullImage);
        ::jstatic["NullImage.NULL_IMAGE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullImage, ["NULL_IMAGE_ARRAY", "NULL_IMAGE"]);
    }
}


