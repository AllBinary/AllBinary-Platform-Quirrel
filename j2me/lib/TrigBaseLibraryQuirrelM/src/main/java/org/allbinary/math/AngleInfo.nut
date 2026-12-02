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
// package org.allbinary.math

::AngleInfo <- class(::JObject) {
    static jclassname = "AngleInfo";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    angleIncrementInfo = null;
    angle = 0;
    frameUtil = null;

    function initFields_AngleInfo() {
        ;
        this.angle = 0;
        this.frameUtil = ::FrameUtil.getInstance_0();
    }
    function staticGet_ANGLE() {
        if (!("AngleInfo.ANGLE" in ::jstatic)) {
            ::jstatic["AngleInfo.ANGLE"] <- null;
            ::jstatic["AngleInfo.ANGLE"] <- "Angle: ";
        }
        return ::jstatic["AngleInfo.ANGLE"];
    }
    function staticSet_ANGLE(value) {
        ::jstatic["AngleInfo.ANGLE"] <- value;
        return value;
    };
    

    function getInstance_1(angleIncrement) {
        return ::AngleInfo().jinit_AngleInfo_1(::AngleIncrementInfoFactory.getInstance_0().getAt_1(angleIncrement));
    }
    

    function jinit_AngleInfo_1(angleIncrementInfo) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AngleInfo();
        this.angleIncrementInfo = angleIncrementInfo;
        return this;
    }
    

    function adjustAngle_1(frame) {
        local newAngle = ::jint(::jint(::jint(this.angleIncrementInfo.getAngleIncrement_0()) * frame) - 90);
        this.setAngle_1(::jshort(this.frameUtil.adjustAngleToFrameAngle_1(newAngle)));
    }
    

    function getAngle_0() {
        return this.angle;
    }
    

    function setAngle_1(angle) {
        this.angle = angle;
    }
    

    function getAngleIncrementInfo_0() {
        return this.angleIncrementInfo;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::AngleInfo.staticGet_ANGLE());
        stringBuffer.appendshort_1(this.angle);
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.getAngleIncrementInfo_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
}


