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

::BufferedImageCacheable <- class(::JObject) {
    static jclassname = "BufferedImageCacheable";
    static jpackage = "org.allbinary.media.image.cache";
    static jinterfaces = " CacheableInterface ";
    key = null;
    bufferedImage = null;

    function initFields_BufferedImageCacheable() {
        ;
        this.bufferedImage = null;
    }
    

    function jinit_BufferedImageCacheable_1(key) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedImageCacheable();
        this.key = key;
        this.setBufferedImage_1(::BufferedImage().jinit_BufferedImage_3(key.getWidth_0(), key.getHeight_0(), key.getType_0()));
        return this;
    }
    

    function getKey_0() {
        return this.key;
    }
    

    function getBufferedImage_0() {
        return this.bufferedImage;
    }
    

    function setBufferedImage_1(bufferedImage) {
        this.bufferedImage = bufferedImage;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(" ");
        stringBuffer.append_1(::jcall(this.getKey_0(), "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
}


