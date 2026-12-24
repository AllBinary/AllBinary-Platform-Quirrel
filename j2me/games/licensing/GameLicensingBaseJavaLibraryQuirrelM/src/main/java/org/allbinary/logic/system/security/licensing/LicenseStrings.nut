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
// package org.allbinary.logic.system.security.licensing

::LicenseStrings <- class(::JObject) {
    static jclassname = "LicenseStrings";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseStrings"];
    LOCKED = null;

    function initFields_LicenseStrings() {
        this.LOCKED = "Demo Locked Feature";
    }

    function jinit_LicenseStrings_0() {
        if (::LicenseStrings.jclinitstate[0] != 3) ::jclinit(::LicenseStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseStrings();
        return this;
    }
    function staticGet_instance() {
        if (::LicenseStrings.jclinitstate[0] != 3) {
            ::jclinit(::LicenseStrings);
            if (!("LicenseStrings.instance" in ::jstatic)) {
                ::jstatic["LicenseStrings.instance"] <- null;
                ::jstatic["LicenseStrings.instance"] <- ::LicenseStrings().jinit_LicenseStrings_0();
            }
        }
        return ::jstatic["LicenseStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::LicenseStrings.jclinitstate[0] != 3) ::jclinit(::LicenseStrings);
        ::jstatic["LicenseStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LicenseStrings.staticGet_instance();
    }
}


