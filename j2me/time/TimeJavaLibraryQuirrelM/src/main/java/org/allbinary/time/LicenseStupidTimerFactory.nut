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
// package org.allbinary.time

::LicenseStupidTimerFactory <- class(::JObject) {
    static jclassname = "LicenseStupidTimerFactory";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseStupidTimerFactory"];

    function initFields_LicenseStupidTimerFactory() {
    }

    function jinit_LicenseStupidTimerFactory_0() {
        if (::LicenseStupidTimerFactory.jclinitstate[0] != 3) ::jclinit(::LicenseStupidTimerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseStupidTimerFactory();
        return this;
    }
    function staticGet_instance() {
        if (::LicenseStupidTimerFactory.jclinitstate[0] != 3) {
            ::jclinit(::LicenseStupidTimerFactory);
            if (!("LicenseStupidTimerFactory.instance" in ::jstatic)) {
                ::jstatic["LicenseStupidTimerFactory.instance"] <- null;
                ::jstatic["LicenseStupidTimerFactory.instance"] <- ::StupidTimer().jinit_StupidTimer_0();
            }
        }
        return ::jstatic["LicenseStupidTimerFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LicenseStupidTimerFactory.jclinitstate[0] != 3) ::jclinit(::LicenseStupidTimerFactory);
        ::jstatic["LicenseStupidTimerFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseStupidTimerFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LicenseStupidTimerFactory.staticGet_instance();
    }
}


