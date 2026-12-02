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

::AngleIncrementInfo <- class(::JObject) {
    static jclassname = "AngleIncrementInfo";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    angleIncrement = 0;
    DOWN_FRAME = null;
    UP_FRAME = null;
    LEFT_FRAME = null;
    RIGHT_FRAME = null;
    frameUtil = null;

    function initFields_AngleIncrementInfo() {
        ;
        ;
        ;
        ;
        ;
        this.frameUtil = ::FrameUtil.getInstance_0();
    }
    function staticGet_INCREMENT() {
        if (!("AngleIncrementInfo.INCREMENT" in ::jstatic)) {
            ::jstatic["AngleIncrementInfo.INCREMENT"] <- null;
            ::jstatic["AngleIncrementInfo.INCREMENT"] <- "Inc: ";
        }
        return ::jstatic["AngleIncrementInfo.INCREMENT"];
    }
    function staticSet_INCREMENT(value) {
        ::jstatic["AngleIncrementInfo.INCREMENT"] <- value;
        return value;
    };
    

    function jinit_AngleIncrementInfo_1(angleIncrement) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AngleIncrementInfo();
        this.angleIncrement = angleIncrement;
        local angleFactory = ::AngleFactory.getInstance_0();
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.DOWN_FRAME = smallIntegerSingletonFactory.getAt_1(::jint(angleFactory.DOWN.getValue_0() / this.angleIncrement));
        this.UP_FRAME = smallIntegerSingletonFactory.getAt_1(::jint(angleFactory.UP.getValue_0()));
        this.LEFT_FRAME = smallIntegerSingletonFactory.getAt_1(::jint(angleFactory.LEFT.getValue_0() / this.angleIncrement));
        this.RIGHT_FRAME = smallIntegerSingletonFactory.getAt_1(::jint(angleFactory.RIGHT.getValue_0() / this.angleIncrement));
        return this;
    }
    

    function getFrameAngle_1(frame) {
        return this.frameUtil.getFrameAngle_2(frame, ::jint(this.angleIncrement));
    }
    

    function getAngleIncrement_0() {
        return this.angleIncrement;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::AngleIncrementInfo.staticGet_INCREMENT()).appendshort_1(this.angleIncrement), "toString_0");
    }
    

    function getClosestGeneralDirection_1(angle) {
        local closestDirection = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(360);
        if ((::jint(::jcall(this.UP_FRAME, "intValue_0") - ::jint(angle)) < ::jint(::jcall(closestDirection, "intValue_0") - ::jint(angle)))) {
            closestDirection = this.UP_FRAME;
        }
        if ((::jint(::jcall(this.DOWN_FRAME, "intValue_0") - ::jint(angle)) < ::jint(::jcall(closestDirection, "intValue_0") - ::jint(angle)))) {
            closestDirection = this.DOWN_FRAME;
        }
        if ((::jint(::jcall(this.LEFT_FRAME, "intValue_0") - ::jint(angle)) < ::jint(::jcall(closestDirection, "intValue_0") - ::jint(angle)))) {
            closestDirection = this.LEFT_FRAME;
        }
        if ((::jint(::jcall(this.RIGHT_FRAME, "intValue_0") - ::jint(angle)) < ::jint(::jcall(closestDirection, "intValue_0") - ::jint(angle)))) {
            closestDirection = this.RIGHT_FRAME;
        }
        return ::jcall(closestDirection, "intValue_0");
    }
}


