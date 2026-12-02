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
// package org.allbinary.logic.system.os.solaris

::SolarisOS <- class(::GenericOperatingSystem) {
    static jclassname = "SolarisOS";
    static jpackage = "org.allbinary.logic.system.os.solaris";
    static jinterfaces = " ";

    function initFields_SolarisOS() {
    }
    

    function jinit_SolarisOS_0() {
        ::GenericOperatingSystem.jinit_GenericOperatingSystem_0.call(this);
        this.initFields_SolarisOS();
        this.scalable = true;
        return this;
    }
    

    function isAutoHide_0() {
        return true;
    }
}


