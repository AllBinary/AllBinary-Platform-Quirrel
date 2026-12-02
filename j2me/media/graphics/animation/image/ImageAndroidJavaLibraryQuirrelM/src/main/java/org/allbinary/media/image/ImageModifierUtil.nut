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
    paint = null;

    function initFields_ImageModifierUtil() {
        this.paint = ::Paint().jinit_Paint_1(::Paint.staticGet_ANTI_ALIAS_FLAG());
    }

    function jinit_ImageModifierUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageModifierUtil();
        return this;
    }
    

    function getInstanceOrCreate_0() {
        return ::ImageModifierUtil().jinit_ImageModifierUtil_0();
    }
    

    function setColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
        this.paint.setColorFilter_1(::PorterDuffColorFilter().jinit_PorterDuffColorFilter_2(::jcall(basicColor, "intValue_0"), ::PorterDuff.staticGet_Mode().SRC_IN));
    }
    

    function changeColor_4(unusedOriginalImage, image, imageIndex, basicColor) {
        this.paint.setColorFilter_1(::PorterDuffColorFilter().jinit_PorterDuffColorFilter_2(::jcall(basicColor, "intValue_0"), ::PorterDuff.staticGet_Mode().SRC_IN));
    }
    

    function setAlpha_4(originalImage, image, imageIndex, alphaInt) {
        if ((alphaInt != this.paint.getAlpha_0())) {
            this.paint.setAlpha_1(alphaInt);
        }
    }
    

    function getImageArray_1(originalImageArray) {
        return originalImageArray;
    }
    

    function handleImage_3(imageArray, index, image) {
    }
    

    function reset_0() {
    }
}


