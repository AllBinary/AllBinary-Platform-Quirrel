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
// package org.allbinary.logic.system.hardware

::NoHardware <- class(::JObject) {
    static jclassname = "NoHardware";
    static jpackage = "org.allbinary.logic.system.hardware";
    static jinterfaces = " HardwareInterface ";
    static jclinitstate = [0, "NoHardware"];

    function initFields_NoHardware() {
    }

    function jinit_NoHardware_0() {
        if (::NoHardware.jclinitstate[0] != 3) ::jclinit(::NoHardware);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoHardware();
        return this;
    }
    function staticGet_instance() {
        if (::NoHardware.jclinitstate[0] != 3) {
            ::jclinit(::NoHardware);
            if (!("NoHardware.instance" in ::jstatic)) {
                ::jstatic["NoHardware.instance"] <- null;
                ::jstatic["NoHardware.instance"] <- ::NoHardware().jinit_NoHardware_0();
            }
        }
        return ::jstatic["NoHardware.instance"];
    }
    function staticSet_instance(value) {
        if (::NoHardware.jclinitstate[0] != 3) ::jclinit(::NoHardware);
        ::jstatic["NoHardware.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoHardware, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NoHardware.staticGet_instance();
    }
    

    function getComponent_1(index) {
        return ::NoHardwareComponent.getInstance_0();
    }
    

    function toString_0() {
        return "No Hardware";
    }
    

    function compareTo_1(hardwareInterface) {
        return true;
    }
    

    function difference_1(hardwareInterface) {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
}


