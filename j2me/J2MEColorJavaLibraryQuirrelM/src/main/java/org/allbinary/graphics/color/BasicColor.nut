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

::BasicColor <- class(::JObject) {
    static jclassname = "BasicColor";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    name = null;
    value = 0;
    redComponent = 0.0;
    greenComponent = 0.0;
    blueComponent = 0.0;
    alphaComponent = 0.0;
    red = 0;
    green = 0;
    blue = 0;
    alpha = 0;

    function initFields_BasicColor() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_BasicColor_3(alphaValue, value, name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicColor();
        this.name = name;
        local tempValue = 0;
        local basicColorUtil = ::BasicColorUtil.getInstance_0();
        if (basicColorUtil.isAlpha) {
            if (basicColorUtil.ffOpaque) {
                tempValue = (alphaValue | value);
            } else {
                tempValue = (0x00000000 | value);
            }
        } else {
            tempValue = value;
        }
        local alphaInt = ((((tempValue >> (24 & 31))) & 255));
        this.alpha = ::jshort(alphaInt);
        this.alphaComponent = ::jtofloat(((::jtofloat(alphaInt)) / (255.0).tofloat()));
        local redInt = ((((tempValue >> (16 & 31))) & 255));
        this.red = ::jshort(redInt);
        this.redComponent = ::jtofloat(((::jtofloat(redInt)) / (255.0).tofloat()));
        local greenInt = ((((tempValue >> (8 & 31))) & 255));
        this.green = ::jshort(greenInt);
        this.greenComponent = ::jtofloat(((::jtofloat(greenInt)) / (255.0).tofloat()));
        local blueInt = (((tempValue) & 255));
        this.blue = ::jshort(blueInt);
        this.blueComponent = ::jtofloat(((::jtofloat(blueInt)) / (255.0).tofloat()));
        this.value = tempValue;
        return this;
    }
    

    function intValue_0() {
        return this.value;
    }
    

    function toInt_0() {
        return this.value;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("BasicColor: ");
        stringBuffer.append_1("Alpha: ");
        stringBuffer.appendshort_1(this.alpha);
        stringBuffer.append_1(" Red: ");
        stringBuffer.appendshort_1(this.red);
        stringBuffer.append_1(" Green: ");
        stringBuffer.appendshort_1(this.green);
        stringBuffer.append_1(" Blue: ");
        stringBuffer.appendshort_1(this.blue);
        stringBuffer.append_1(" Value: ");
        stringBuffer.appendint_1(this.value);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getRedComponent_0() {
        return this.redComponent;
    }
    

    function getGreenComponent_0() {
        return this.greenComponent;
    }
    

    function getBlueComponent_0() {
        return this.blueComponent;
    }
    

    function getAlphaComponent_0() {
        return this.alphaComponent;
    }
}


