/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.system.hardware.components.interfaces

::NoHardwareComponent <- class(::JObject) {
    static jclassname = "NoHardwareComponent";
    static jpackage = "org.allbinary.logic.system.hardware.components.interfaces";
    static jinterfaces = " HardwareComponentInterface ";
    static jclinitstate = [0, "NoHardwareComponent"];

    function initFields_NoHardwareComponent() {
    }

    function jinit_NoHardwareComponent_0() {
        if (::NoHardwareComponent.jclinitstate[0] != 3) ::jclinit(::NoHardwareComponent);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoHardwareComponent();
        return this;
    }
    function staticGet_instance() {
        if (::NoHardwareComponent.jclinitstate[0] != 3) {
            ::jclinit(::NoHardwareComponent);
            if (!("NoHardwareComponent.instance" in ::jstatic)) {
                ::jstatic["NoHardwareComponent.instance"] <- null;
                ::jstatic["NoHardwareComponent.instance"] <- ::NoHardwareComponent().jinit_NoHardwareComponent_0();
            }
        }
        return ::jstatic["NoHardwareComponent.instance"];
    }
    function staticSet_instance(value) {
        if (::NoHardwareComponent.jclinitstate[0] != 3) ::jclinit(::NoHardwareComponent);
        ::jstatic["NoHardwareComponent.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoHardwareComponent, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NoHardwareComponent.staticGet_instance();
    }
    

    function compareTo_1(componentInterface) {
        if ((this == componentInterface)) {
            return true;
        }
        return false;
    }
    

    function toString_0() {
        return ::StringUtil.getInstance_0().NULL_STRING;
    }
}


