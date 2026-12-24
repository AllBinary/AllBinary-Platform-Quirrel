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
// package org.allbinary.logic.math

::Orientation <- class(::JObject) {
    static jclassname = "Orientation";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "Orientation"];
    yaw = null;
    pitch = null;
    roll = null;

    function initFields_Orientation() {
        this.yaw = ::BasicDecimal().jinit_BasicDecimal_1(0);
        this.pitch = ::BasicDecimal().jinit_BasicDecimal_1(0);
        this.roll = ::BasicDecimal().jinit_BasicDecimal_1(0);
    }
    function staticGet_NONE() {
        if (::Orientation.jclinitstate[0] != 3) {
            ::jclinit(::Orientation);
            if (!("Orientation.NONE" in ::jstatic)) {
                ::jstatic["Orientation.NONE"] <- null;
                ::jstatic["Orientation.NONE"] <- ::Orientation().jinit_Orientation_3(0, 0, 0);
            }
        }
        return ::jstatic["Orientation.NONE"];
    }
    function staticSet_NONE(value) {
        if (::Orientation.jclinitstate[0] != 3) ::jclinit(::Orientation);
        ::jstatic["Orientation.NONE"] <- value;
        return value;
    };
    function staticGet_SINGLETON() {
        if (::Orientation.jclinitstate[0] != 3) {
            ::jclinit(::Orientation);
            if (!("Orientation.SINGLETON" in ::jstatic)) {
                ::jstatic["Orientation.SINGLETON"] <- null;
                ::jstatic["Orientation.SINGLETON"] <- ::Orientation().jinit_Orientation_3(0, 0, 0);
            }
        }
        return ::jstatic["Orientation.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::Orientation.jclinitstate[0] != 3) ::jclinit(::Orientation);
        ::jstatic["Orientation.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Orientation, ["NONE", "SINGLETON"]);
    }
    

    function getInstance_3(yaw, pitch, roll) {
        if (::Orientation.jclinitstate[0] != 3) ::jclinit(::Orientation);
        ::Orientation.staticGet_SINGLETON().yaw.setint_1(yaw);
        ::Orientation.staticGet_SINGLETON().pitch.setint_1(pitch);
        ::Orientation.staticGet_SINGLETON().roll.setint_1(roll);
        return ::Orientation.staticGet_SINGLETON();
    }
    

    function jinit_Orientation_3(yaw, pitch, roll) {
        if (::Orientation.jclinitstate[0] != 3) ::jclinit(::Orientation);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Orientation();
        this.yaw.setint_1(yaw);
        this.pitch.setint_1(pitch);
        this.roll.setint_1(roll);
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Y: ");
        stringBuffer.append_1(::jcall(this.yaw, "toString_0"));
        stringBuffer.append_1(" P: ");
        stringBuffer.append_1(::jcall(this.pitch, "toString_0"));
        stringBuffer.append_1(" R: ");
        stringBuffer.append_1(::jcall(this.roll, "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
}


