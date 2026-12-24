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

//ActualPlatform
::SystemProperties <- class(::JObject) {
    static jclassname = "SystemProperties";
    static jpackage = "org.allbinary.logic.system.os";
    static jinterfaces = " ";
    static jclinitstate = [0, "SystemProperties"];
    OS_NAME = null;
    OS_ARCH = null;
    OS_VERSION = null;
    USER_HOME = null;

    function initFields_SystemProperties() {
        this.OS_NAME = "os.name";
        this.OS_ARCH = "os.arch";
        this.OS_VERSION = "os.version";
        this.USER_HOME = "user.home";
    }
    function staticGet_instance() {
        if (::SystemProperties.jclinitstate[0] != 3) {
            ::jclinit(::SystemProperties);
            if (!("SystemProperties.instance" in ::jstatic)) {
                ::jstatic["SystemProperties.instance"] <- null;
                ::jstatic["SystemProperties.instance"] <- ::SystemProperties().jinit_SystemProperties_0();
            }
        }
        return ::jstatic["SystemProperties.instance"];
    }
    function staticSet_instance(value) {
        if (::SystemProperties.jclinitstate[0] != 3) ::jclinit(::SystemProperties);
        ::jstatic["SystemProperties.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SystemProperties, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SystemProperties.staticGet_instance();
    }
    

    function jinit_SystemProperties_0() {
        if (::SystemProperties.jclinitstate[0] != 3) ::jclinit(::SystemProperties);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SystemProperties();
        return this;
    }
    

    function getName_0() {
        return ::System.getProperty_1(this.OS_NAME);
    }
    

    function getArch_0() {
        return ::System.getProperty_1(this.OS_ARCH);
    }
    

    function getVersion_0() {
        return ::System.getProperty_1(this.OS_VERSION);
    }
    

    function getUserHomePath_0() {
        return ::System.getProperty_1(this.USER_HOME);
    }
}


