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
// package org.allbinary.media.image.comparison.color

::ColorDelta <- class(::JObject) {
    static jclassname = "ColorDelta";
    static jpackage = "org.allbinary.media.image.comparison.color";
    static jinterfaces = " CacheableInterface ";
    rgb1 = 0;
    rgb2 = 0;
    key = null;

    function initFields_ColorDelta() {
        this.rgb1 = 0;
        this.rgb2 = 0;
        ;
    }
    

    function jinit_ColorDelta_2(rgb1, rgb2) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorDelta();
        this.setRgb1_1(rgb1);
        this.setRgb2_1(rgb2);
        this.key = ::ColorDelta.getKey_2(rgb1, rgb2);
        return this;
    }
    

    function getKey_0() {
        return this.key;
    }
    

    function getKey_2(rgb1, rgb2) {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::Integer.toString_1(rgb1)).append_1(::CommonSeps.getInstance_0().UNDERSCORE).append_1(::Integer.toString_1(rgb2)), "toString_0");
    }
    

    function getRgb1_0() {
        return this.rgb1;
    }
    

    function setRgb1_1(rgb1) {
        this.rgb1 = rgb1;
    }
    

    function getRgb2_0() {
        return this.rgb2;
    }
    

    function setRgb2_1(rgb2) {
        this.rgb2 = rgb2;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("ColorDelta: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.getKey_0())).append_1(" RGB1: ").appendint_1(this.getRgb1_0()).append_1(" RGB2: ").appendint_1(this.getRgb2_0()), "toString_0");
    }
}


