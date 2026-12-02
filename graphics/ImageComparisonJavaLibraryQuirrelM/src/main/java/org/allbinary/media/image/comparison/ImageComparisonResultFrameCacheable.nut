/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.image.comparison

::ImageComparisonResultFrameCacheable <- class(::JObject) {
    static jclassname = "ImageComparisonResultFrameCacheable";
    static jpackage = "org.allbinary.media.image.comparison";
    static jinterfaces = " CacheableInterface ";
    frame = null;
    imageComparisonResult = null;

    function initFields_ImageComparisonResultFrameCacheable() {
        ;
        this.imageComparisonResult = null;
    }
    

    function jinit_ImageComparisonResultFrameCacheable_2(imageComparisonResult, frame) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageComparisonResultFrameCacheable();
        this.setImageComparisonResult_1(imageComparisonResult);
        this.frame = frame;
        return this;
    }
    

    function getKey_0() {
        return this.frame;
    }
    

    function getFrame_0() {
        return this.frame;
    }
    

    function setFrame_1(frame) {
        this.frame = frame;
    }
    

    function getImageComparisonResult_0() {
        return this.imageComparisonResult;
    }
    

    function setImageComparisonResult_1(imageComparisonResult) {
        this.imageComparisonResult = imageComparisonResult;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(" Frame: ");
        stringBuffer.appendlong_1(this.getFrame_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


