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
// package org.allbinary.media.image.analysis

::ColorRange <- class(::JObject) {
    static jclassname = "ColorRange";
    static jpackage = "org.allbinary.media.image.analysis";
    static jinterfaces = " ColorRangeInterface ";
    minRed = 0;
    maxRed = 0;
    minGreen = 0;
    maxGreen = 0;
    minBlue = 0;
    maxBlue = 0;

    function initFields_ColorRange() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_ColorRange_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorRange();
        this.minRed = 0;
        this.maxRed = 0;
        this.minGreen = 0;
        this.maxGreen = 0;
        this.minBlue = 0;
        this.maxBlue = 0;
        return this;
    }
    

    function getMinRed_0() {
        return this.minRed;
    }
    

    function setMinRed_1(minRed) {
        this.minRed = minRed;
    }
    

    function getMaxRed_0() {
        return this.maxRed;
    }
    

    function setMaxRed_1(maxRed) {
        this.maxRed = maxRed;
    }
    

    function getMinGreen_0() {
        return this.minGreen;
    }
    

    function setMinGreen_1(minGreen) {
        this.minGreen = minGreen;
    }
    

    function getMaxGreen_0() {
        return this.maxGreen;
    }
    

    function setMaxGreen_1(maxGreen) {
        this.maxGreen = maxGreen;
    }
    

    function getMinBlue_0() {
        return this.minBlue;
    }
    

    function setMinBlue_1(minBlue) {
        this.minBlue = minBlue;
    }
    

    function getMaxBlue_0() {
        return this.maxBlue;
    }
    

    function setMaxBlue_1(maxBlue) {
        this.maxBlue = maxBlue;
    }
    

    function isInRange_1(color) {
        if (((((((color.getRed_0() >= this.getMinRed_0()) && (color.getRed_0() <= this.getMaxRed_0())) && (color.getGreen_0() >= this.getMinGreen_0())) && (color.getGreen_0() <= this.getMaxGreen_0())) && (color.getBlue_0() >= this.getMinBlue_0())) && (color.getBlue_0() <= this.getMaxBlue_0()))) {
            return true;
        } else {
            return false;
        }
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("getMinRed(): ");
        stringBuffer.appendint_1(this.getMinRed_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("getMaxRed(): ");
        stringBuffer.appendint_1(this.getMaxRed_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("getMinGreen(): ");
        stringBuffer.appendint_1(this.getMinGreen_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("getMaxGreen(): ");
        stringBuffer.appendint_1(this.getMaxGreen_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("getMinBlue(): ");
        stringBuffer.appendint_1(this.getMinGreen_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("getMaxBlue(): ");
        stringBuffer.appendint_1(this.getMaxBlue_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


