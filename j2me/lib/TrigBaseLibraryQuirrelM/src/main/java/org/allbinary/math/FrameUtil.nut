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

::FrameUtil <- class(::JObject) {
    static jclassname = "FrameUtil";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "FrameUtil"];

    function initFields_FrameUtil() {
    }
    function staticGet_instance() {
        if (::FrameUtil.jclinitstate[0] != 3) {
            ::jclinit(::FrameUtil);
            if (!("FrameUtil.instance" in ::jstatic)) {
                ::jstatic["FrameUtil.instance"] <- null;
                ::jstatic["FrameUtil.instance"] <- ::FrameUtil().jinit_FrameUtil_0();
            }
        }
        return ::jstatic["FrameUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FrameUtil.jclinitstate[0] != 3) ::jclinit(::FrameUtil);
        ::jstatic["FrameUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FrameUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FrameUtil.staticGet_instance();
    }
    

    function jinit_FrameUtil_0() {
        if (::FrameUtil.jclinitstate[0] != 3) ::jclinit(::FrameUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FrameUtil();
        return this;
    }
    

    function getFrameForAngle_2(angle, angleIncrement) {
        return ::jint(this.adjustAngleToFrameAngle_1(::jint(angle)) / angleIncrement);
    }
    

    function getFrameAngle_2(frame, angleIncrement) {
        local frameAngle = ::jint(::jint(angleIncrement * frame) - 90);
        return this.adjustAngleToFrameAngle_1(frameAngle);
    }
    

    function adjustAngleToFrameAngle_1(currentAngle) {
        local angleFactory = ::AngleFactory.getInstance_0();
        if ((currentAngle > 359)) {
            currentAngle = (::jint(currentAngle - ::jint(angleFactory.TOTAL_ANGLE)));
            while ((currentAngle > 359)) {
                currentAngle = (::jint(currentAngle - ::jint(angleFactory.TOTAL_ANGLE)));
            }
        }
        if ((currentAngle < 0)) {
            currentAngle = (::jint(currentAngle + ::jint(angleFactory.TOTAL_ANGLE)));
            while ((currentAngle < 0)) {
                currentAngle = (::jint(currentAngle + ::jint(angleFactory.TOTAL_ANGLE)));
            }
        }
        return currentAngle;
    }
}


