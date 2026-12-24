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

::AngleFactory <- class(::JObject) {
    static jclassname = "AngleFactory";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "AngleFactory"];
    logUtil = null;
    TOTAL_ANGLE = 0;
    QUARTER_TOTAL_ANGLE = 0;
    angleArray = null;
    NEGATIVE_ONE = 0;
    NOT_ANGLE = null;
    DOWN = null;
    UP = null;
    LEFT = null;
    RIGHT = null;
    frameUtil = null;

    function initFields_AngleFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.TOTAL_ANGLE = 360;
        this.QUARTER_TOTAL_ANGLE = 90;
        this.angleArray = ::jnewarray(::jint(this.TOTAL_ANGLE), null);
        this.NEGATIVE_ONE = ::jshort(::jint(-1));
        this.NOT_ANGLE = ::NamedAngle().jinit_NamedAngle_2(this.NEGATIVE_ONE, ::CommonStrings.getInstance_0().EMPTY);
        ;
        ;
        ;
        ;
        this.frameUtil = ::FrameUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::AngleFactory.jclinitstate[0] != 3) {
            ::jclinit(::AngleFactory);
            if (!("AngleFactory.instance" in ::jstatic)) {
                ::jstatic["AngleFactory.instance"] <- null;
                ::jstatic["AngleFactory.instance"] <- ::AngleFactory().jinit_AngleFactory_0();
            }
        }
        return ::jstatic["AngleFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AngleFactory.jclinitstate[0] != 3) ::jclinit(::AngleFactory);
        ::jstatic["AngleFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AngleFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AngleFactory.staticGet_instance();
    }
    

    function jinit_AngleFactory_0() {
        if (::AngleFactory.jclinitstate[0] != 3) ::jclinit(::AngleFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AngleFactory();
        local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        local total = ::jshort(this.angleArray.len());
        this.UP = ::NamedAngle().jinit_NamedAngle_2(::jshort(0), commonPhoneStrings.UP);
        this.angleArray[0] = this.UP;
        for (local index = 1; (index < 90); index++) {
            this.angleArray[index] = ::Angle().jinit_Angle_1(::jshort(index));
        }
        this.RIGHT = ::NamedAngle().jinit_NamedAngle_2(::jshort(90), commonPhoneStrings.RIGHT);
        this.angleArray[90] = this.RIGHT;
        for (local index = 91; (index < 180); index++) {
            this.angleArray[index] = ::Angle().jinit_Angle_1(::jshort(index));
        }
        this.DOWN = ::NamedAngle().jinit_NamedAngle_2(::jshort(180), commonPhoneStrings.DOWN);
        this.angleArray[180] = this.DOWN;
        for (local index = 181; (index < 270); index++) {
            this.angleArray[index] = ::Angle().jinit_Angle_1(::jshort(index));
        }
        this.LEFT = ::NamedAngle().jinit_NamedAngle_2(::jshort(270), commonPhoneStrings.LEFT);
        this.angleArray[270] = this.LEFT;
        for (local index = 271; (index < ::jint(total)); index++) {
            this.angleArray[index] = ::Angle().jinit_Angle_1(::jshort(index));
        }
        return this;
    }
    

    function getAt_1(index) {
        local adjustedIndex = this.frameUtil.adjustAngleToFrameAngle_1(index);
        return this.angleArray[adjustedIndex];
    }
    

    function getClosestDirection_1(angle) {
        if (((((angle >= 315) && (angle < 360))) || (((angle >= 0) && (angle < 45))))) {
            return this.UP;
        } else if (((angle >= 45) && (angle < 135))) {
            return this.RIGHT;
        } else if (((angle >= 135) && (angle < 225))) {
            return this.DOWN;
        } else if (((angle >= 225) && (angle < 315))) {
            return this.LEFT;
        }
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGeneralDirection_0() {
        return this.NOT_ANGLE;
    }
    

    function main_1(args) {
        if (::AngleFactory.jclinitstate[0] != 3) ::jclinit(::AngleFactory);
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local angleFactory = ::AngleFactory.getInstance_0();
        for (local index = 0; (index < 360); index++) {
            stringMaker.appendint_1(index).append_1(::CommonSeps.getInstance_0().FORWARD_SLASH).appendshort_1(angleFactory.getClosestDirection_1(index).getValue_0()).append_1(::CommonSeps.getInstance_0().NEW_LINE);
        }
        ::LogUtil.getInstance_0().putF_3(::jcall(stringMaker, "toString_0"), "main", "main");
    }
}


