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

::ColorAverage <- class(::JObject) {
    static jclassname = "ColorAverage";
    static jpackage = "org.allbinary.media.image.analysis";
    static jinterfaces = " ";
    avgRed = 0.0;
    avgGreen = 0.0;
    avgBlue = 0.0;

    function initFields_ColorAverage() {
        this.avgRed = 0.0;
        this.avgGreen = 0.0;
        this.avgBlue = 0.0;
    }
    

    function jinit_ColorAverage_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorAverage();
        this.setAvgRed_1(0);
        this.setAvgGreen_1(0);
        this.setAvgBlue_1(0);
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("getAvgRed(): ");
        stringBuffer.appendfloat_1(this.getAvgRed_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("getAvgRed(): ");
        stringBuffer.appendfloat_1(this.getAvgRed_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("getAvgGreen(): ");
        stringBuffer.appendfloat_1(this.getAvgGreen_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getAvgRed_0() {
        return this.avgRed;
    }
    

    function setAvgRed_1(avgRed) {
        this.avgRed = avgRed;
    }
    

    function getAvgGreen_0() {
        return this.avgGreen;
    }
    

    function setAvgGreen_1(avgGreen) {
        this.avgGreen = avgGreen;
    }
    

    function getAvgBlue_0() {
        return this.avgBlue;
    }
    

    function setAvgBlue_1(avgBlue) {
        this.avgBlue = avgBlue;
    }
}


