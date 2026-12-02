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

::BufferedImageInfo <- class(::JObject) {
    static jclassname = "BufferedImageInfo";
    static jpackage = "org.allbinary.media.image.cache";
    static jinterfaces = " ";
    width = 0;
    height = 0;
    type_ = 0;

    function initFields_BufferedImageInfo() {
        ;
        ;
        ;
    }
    

    function jinit_BufferedImageInfo_3(width, height, type_) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedImageInfo();
        this.width = width;
        this.height = height;
        this.type_ = type_;
        return this;
    }
    

    function getWidth_0() {
        return this.width;
    }
    

    function setWidth_1(width) {
        this.width = width;
    }
    

    function getHeight_0() {
        return this.height;
    }
    

    function setHeight_1(height) {
        this.height = height;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function setType_1(type_) {
        this.type_ = type_;
    }
    

    function toString_0() {
        local commonLabels = ::CommonLabels.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("BufferedImageInfo -");
        stringBuffer.append_1(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(this.getWidth_0());
        stringBuffer.append_1(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(this.getHeight_0());
        stringBuffer.append_1(" Type: ");
        stringBuffer.appendint_1(this.getType_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


