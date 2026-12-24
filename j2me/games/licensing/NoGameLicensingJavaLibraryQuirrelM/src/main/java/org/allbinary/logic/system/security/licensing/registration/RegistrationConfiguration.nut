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
// package org.allbinary.logic.system.security.licensing.registration

::RegistrationConfiguration <- class(::JObject) {
    static jclassname = "RegistrationConfiguration";
    static jpackage = "org.allbinary.logic.system.security.licensing.registration";
    static jinterfaces = " ";
    static jclinitstate = [0, "RegistrationConfiguration"];
    registrationCode = null;
    NAME = null;

    function initFields_RegistrationConfiguration() {
        this.registrationCode = "No Registration Code";
        this.NAME = "registrationid";
    }
    function staticGet_SINGLETON() {
        if (::RegistrationConfiguration.jclinitstate[0] != 3) {
            ::jclinit(::RegistrationConfiguration);
            if (!("RegistrationConfiguration.SINGLETON" in ::jstatic)) {
                ::jstatic["RegistrationConfiguration.SINGLETON"] <- null;
                ::jstatic["RegistrationConfiguration.SINGLETON"] <- ::RegistrationConfiguration().jinit_RegistrationConfiguration_0();
            }
        }
        return ::jstatic["RegistrationConfiguration.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RegistrationConfiguration.jclinitstate[0] != 3) ::jclinit(::RegistrationConfiguration);
        ::jstatic["RegistrationConfiguration.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RegistrationConfiguration, ["SINGLETON"]);
    }
    

    function jinit_RegistrationConfiguration_0() {
        if (::RegistrationConfiguration.jclinitstate[0] != 3) ::jclinit(::RegistrationConfiguration);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RegistrationConfiguration();
        return this;
    }
    

    function getInstance_0() {
        return ::RegistrationConfiguration.staticGet_SINGLETON();
    }
    

    function read_0() {
    }
    

    function write_0() {
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("Registration Code: ").append_1(this.getRegistrationCode_0()), "toString_0");
    }
    

    function setRegistrationCode_1(registrationCode) {
        this.registrationCode = registrationCode;
    }
    

    function getRegistrationCode_0() {
        return this.registrationCode;
    }
}


