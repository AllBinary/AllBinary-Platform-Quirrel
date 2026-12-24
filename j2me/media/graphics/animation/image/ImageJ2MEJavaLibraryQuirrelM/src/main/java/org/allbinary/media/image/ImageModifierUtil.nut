/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image

::ImageModifierUtil <- class(::JObject) {
    static jclassname = "ImageModifierUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageModifierUtil"];

    function initFields_ImageModifierUtil() {
    }

    function jinit_ImageModifierUtil_0() {
        if (::ImageModifierUtil.jclinitstate[0] != 3) ::jclinit(::ImageModifierUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageModifierUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ImageModifierUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageModifierUtil);
            if (!("ImageModifierUtil.instance" in ::jstatic)) {
                ::jstatic["ImageModifierUtil.instance"] <- null;
                ::jstatic["ImageModifierUtil.instance"] <- ::ImageModifierUtil().jinit_ImageModifierUtil_0();
            }
        }
        return ::jstatic["ImageModifierUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageModifierUtil.jclinitstate[0] != 3) ::jclinit(::ImageModifierUtil);
        ::jstatic["ImageModifierUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageModifierUtil, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        return ::ImageModifierUtil.staticGet_instance();
    }
    

    function setColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
    }
    

    function changeColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
    }
    

    function setAlpha_4(originalImage, image, imageIndex, alphaInt) {
    }
    

    function getImageArray_1(originalImageArray) {
        return originalImageArray;
    }
    

    function handleImage_3(imageArray, index, image) {
    }
    

    function reset_0() {
    }
}


