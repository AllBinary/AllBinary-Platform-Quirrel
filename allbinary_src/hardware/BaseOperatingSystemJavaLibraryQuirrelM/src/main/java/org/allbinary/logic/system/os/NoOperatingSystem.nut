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
// package org.allbinary.logic.system.os

::NoOperatingSystem <- class(::GenericOperatingSystem) {
    static jclassname = "NoOperatingSystem";
    static jpackage = "org.allbinary.logic.system.os";
    static jinterfaces = " ";

    function initFields_NoOperatingSystem() {
    }
    function staticGet_NO_OPERATING_SYSTEM() {
        if (!("NoOperatingSystem.NO_OPERATING_SYSTEM" in ::jstatic)) {
            ::jstatic["NoOperatingSystem.NO_OPERATING_SYSTEM"] <- null;
            ::jstatic["NoOperatingSystem.NO_OPERATING_SYSTEM"] <- ::GenericOperatingSystem().jinit_GenericOperatingSystem_0();
        }
        return ::jstatic["NoOperatingSystem.NO_OPERATING_SYSTEM"];
    }
    function staticSet_NO_OPERATING_SYSTEM(value) {
        ::jstatic["NoOperatingSystem.NO_OPERATING_SYSTEM"] <- value;
        return value;
    };
    

    function jinit_NoOperatingSystem_0() {
        ::GenericOperatingSystem.jinit_GenericOperatingSystem_0.call(this);
        this.initFields_NoOperatingSystem();
        return this;
    }
}


