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
// package org.allbinary.media.image.cache

::BufferedImageFrameCacheable <- class(::JObject) {
    static jclassname = "BufferedImageFrameCacheable";
    static jpackage = "org.allbinary.media.image.cache";
    static jinterfaces = " CacheableInterface ";
    frame = null;
    bufferedImage = null;

    function initFields_BufferedImageFrameCacheable() {
        ;
        this.bufferedImage = null;
    }
    

    function jinit_BufferedImageFrameCacheable_2(bufferedImage, frame) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedImageFrameCacheable();
        this.frame = frame;
        this.setBufferedImage_1(bufferedImage);
        return this;
    }
    

    function getKey_0() {
        return this.frame;
    }
    

    function getBufferedImage_0() {
        return this.bufferedImage;
    }
    

    function setBufferedImage_1(bufferedImage) {
        this.bufferedImage = bufferedImage;
    }
    

    function getFrame_0() {
        return this.frame;
    }
    

    function setFrame_1(frame) {
        this.frame = frame;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(" Frame: ");
        stringBuffer.appendlong_1(this.getFrame_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


