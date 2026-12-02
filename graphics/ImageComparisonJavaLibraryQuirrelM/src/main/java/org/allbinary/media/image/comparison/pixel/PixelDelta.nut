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
// package org.allbinary.media.image.comparison.pixel

::PixelDelta <- class(::JObject) {
    static jclassname = "PixelDelta";
    static jpackage = "org.allbinary.media.image.comparison.pixel";
    static jinterfaces = " CacheableInterface ";
    point = null;
    colorDelta = null;
    key = null;

    function initFields_PixelDelta() {
        this.point = null;
        this.colorDelta = null;
        ;
    }
    

    function jinit_PixelDelta_2(point, colorDelta) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PixelDelta();
        this.setPoint_1(point);
        this.setColorDelta_1(colorDelta);
        this.key = ::PixelDelta.getKey_2(this.getPoint_0(), this.getColorDelta_0());
        return this;
    }
    

    function getKey_0() {
        return this.key;
    }
    

    function getKey_2(point, colorDelta) {
        return ::jcall(::StringMaker().jinit_StringMaker_0().appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", point)).append_1(::CommonSeps.getInstance_0().UNDERSCORE).append_1(::jcall(colorDelta.getKey_0(), "toString_0")), "toString_0");
    }
    

    function getPoint_0() {
        return this.point;
    }
    

    function setPoint_1(point) {
        this.point = point;
    }
    

    function getColorDelta_0() {
        return this.colorDelta;
    }
    

    function setColorDelta_1(colorDelta) {
        this.colorDelta = colorDelta;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("PixelDelta: Point: ").append_1(::jcall(this.point, "toString_0")).append_1(::CommonSeps.getInstance_0().SPACE).append_1(::jcall(this.colorDelta, "toString_0")), "toString_0");
    }
}


