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
// package org.allbinary.graphics.color

::BasicColorFactory <- class(::JObject) {
    static jclassname = "BasicColorFactory";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicColorFactory"];
    NULL_COLOR = null;
    TAN = null;
    SKIN_PINK = null;
    RED = null;
    LIGHT_RED = null;
    DARK_GREEN = null;
    GREEN = null;
    LIGHT_GREEN = null;
    PURPLE = null;
    BLUE = null;
    LIGHT_BLUE = null;
    VERY_LIGHT_BLUE = null;
    PUCE = null;
    AQUA = null;
    YELLOW = null;
    PINK = null;
    BLACK = null;
    GREY = null;
    LIGHT_GREY = null;
    DARK_GREY = null;
    ORANGE = null;
    BROWN = null;
    WHITE = null;
    TRANSPARENT_COLOR = null;
    TRANSPARENT_GREY = null;
    TRANSPARENT_BLACK = null;
    TRANSPARENT_RED = null;
    CLEAR_COLOR = null;
    BORDER_COLOR = null;

    function initFields_BasicColorFactory() {
        this.NULL_COLOR = this.createInstanceARGB_5(255, 255, 255, 255, "null color");
        this.TAN = this.createInstance_1(0xE9D8B5);
        this.SKIN_PINK = this.createInstance_1(0xFDCECE);
        this.RED = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0xFF0000, "red");
        this.LIGHT_RED = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0xFFA0A0, "light red");
        this.DARK_GREEN = this.createInstance_1(0x00FF00);
        this.GREEN = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0x00DD00, "green");
        this.LIGHT_GREEN = this.createInstance_1(0x007700);
        this.PURPLE = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0x400040, "purple");
        this.BLUE = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0x0000FF, "blue");
        this.LIGHT_BLUE = this.createInstance_1(0x00aaff);
        this.VERY_LIGHT_BLUE = this.createInstance_1(0x000033);
        this.PUCE = this.createInstance_1(0xFF00AA);
        this.AQUA = this.createInstance_1(0x00FFFF);
        this.YELLOW = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0xFFFF00, "yellow");
        this.PINK = this.createInstance_1(0xFF00FF);
        this.BLACK = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0x000000, "black");
        this.GREY = this.createInstanceAN_3(::BasicColorUtil.getInstance_0().ALPHA, 0xAAAAAA, "grey");
        this.LIGHT_GREY = this.createInstance_1(0xC0C0C0);
        this.DARK_GREY = this.createInstance_1(0x404040);
        this.ORANGE = this.createInstance_1(0xe07718);
        this.BROWN = this.createInstance_1(0x956B00);
        this.WHITE = this.createInstance_1(0xFFFFFF);
        this.TRANSPARENT_COLOR = this.createInstanceAN_3(0x00000000, 0x000000, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.TRANSPARENT_GREY = this.createInstanceAN_3(0x52000000, 0xECECEC, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.TRANSPARENT_BLACK = this.createInstanceAN_3(0x52000000, 0x000000, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.TRANSPARENT_RED = this.createInstanceAN_3(0x52000000, 0xFF0000, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.CLEAR_COLOR = this.BLACK;
        this.BORDER_COLOR = this.WHITE;
    }

    function jinit_BasicColorFactory_0() {
        if (::BasicColorFactory.jclinitstate[0] != 3) ::jclinit(::BasicColorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicColorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::BasicColorFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicColorFactory);
            if (!("BasicColorFactory.instance" in ::jstatic)) {
                ::jstatic["BasicColorFactory.instance"] <- null;
                ::jstatic["BasicColorFactory.instance"] <- ::BasicColorFactory().jinit_BasicColorFactory_0();
            }
        }
        return ::jstatic["BasicColorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicColorFactory.jclinitstate[0] != 3) ::jclinit(::BasicColorFactory);
        ::jstatic["BasicColorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicColorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicColorFactory.staticGet_instance();
    }
    

    function createInstance_1(value) {
        return ::BasicColor().jinit_BasicColor_3(::BasicColorUtil.getInstance_0().ALPHA, value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function createInstanceA_2(alphaValue, value) {
        return ::BasicColor().jinit_BasicColor_3(alphaValue, value, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function createInstanceAN_3(alphaValue, value, name) {
        return ::BasicColor().jinit_BasicColor_3(alphaValue, value, name);
    }
    

    function createInstanceARGB_5(alphaValue, r, g, b, name) {
        local ALPHA_MASK = ::jint(0xFF000000);
        return ::BasicColor().jinit_BasicColor_3(alphaValue, ::jint(::jint(::jint((((::jint(alphaValue << (24 & 31))) & ALPHA_MASK)) + (((::jint(r << (16 & 31))) & 0x00FF0000))) + (((::jint(g << (8 & 31))) & 0x0000FF00))) + ((b & 0x000000FF))), ::StringUtil.getInstance_0().EMPTY_STRING);
    }
}


