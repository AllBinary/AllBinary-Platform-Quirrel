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
// package org.allbinary.media.image.io

::IIOImageCacheable <- class(::JObject) {
    static jclassname = "IIOImageCacheable";
    static jpackage = "org.allbinary.media.image.io";
    static jinterfaces = " CacheableInterface ";
    key = null;
    iioImage = null;

    function initFields_IIOImageCacheable() {
        ;
        this.iioImage = null;
    }
    

    function jinit_IIOImageCacheable_1(key) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IIOImageCacheable();
        this.key = key;
        return this;
    }
    

    function getKey_0() {
        return this.key;
    }
    

    function setBufferedImage_1(bufferedImage) {
        this.setIioImage_1(::IIOImage().jinit_IIOImage_3(bufferedImage, null, null));
    }
    

    function getIioImage_0() {
        return this.iioImage;
    }
    

    function setIioImage_1(iioImage) {
        this.iioImage = iioImage;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(" Reusable IIOImage");
        return ::jcall(stringBuffer, "toString_0");
    }
}


