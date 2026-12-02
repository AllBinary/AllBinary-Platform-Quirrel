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

::ColorLevel <- class(::JObject) {
    static jclassname = "ColorLevel";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";

    function initFields_ColorLevel() {
    }
    function staticGet_COLOR_MASK() {
        if (!("ColorLevel.COLOR_MASK" in ::jstatic)) {
            ::jstatic["ColorLevel.COLOR_MASK"] <- 0;
            ::jstatic["ColorLevel.COLOR_MASK"] <- 0x00FFFFFF;
        }
        return ::jstatic["ColorLevel.COLOR_MASK"];
    }
    function staticSet_COLOR_MASK(value) {
        ::jstatic["ColorLevel.COLOR_MASK"] <- value;
        return value;
    };
    function staticGet_MIN() {
        if (!("ColorLevel.MIN" in ::jstatic)) {
            ::jstatic["ColorLevel.MIN"] <- 0;
            ::jstatic["ColorLevel.MIN"] <- 0x44;
        }
        return ::jstatic["ColorLevel.MIN"];
    }
    function staticSet_MIN(value) {
        ::jstatic["ColorLevel.MIN"] <- value;
        return value;
    };
    function staticGet_AVG() {
        if (!("ColorLevel.AVG" in ::jstatic)) {
            ::jstatic["ColorLevel.AVG"] <- 0;
            ::jstatic["ColorLevel.AVG"] <- 0x77;
        }
        return ::jstatic["ColorLevel.AVG"];
    }
    function staticSet_AVG(value) {
        ::jstatic["ColorLevel.AVG"] <- value;
        return value;
    };
    function staticGet_LIGHT() {
        if (!("ColorLevel.LIGHT" in ::jstatic)) {
            ::jstatic["ColorLevel.LIGHT"] <- 0;
            ::jstatic["ColorLevel.LIGHT"] <- 0xAA;
        }
        return ::jstatic["ColorLevel.LIGHT"];
    }
    function staticSet_LIGHT(value) {
        ::jstatic["ColorLevel.LIGHT"] <- value;
        return value;
    };
    function staticGet_HIGH() {
        if (!("ColorLevel.HIGH" in ::jstatic)) {
            ::jstatic["ColorLevel.HIGH"] <- 0;
            ::jstatic["ColorLevel.HIGH"] <- 0xEE;
        }
        return ::jstatic["ColorLevel.HIGH"];
    }
    function staticSet_HIGH(value) {
        ::jstatic["ColorLevel.HIGH"] <- value;
        return value;
    };
    

    function jinit_ColorLevel_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorLevel();
        return this;
    }
}


