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

::LicenseInterfaceSingleton <- class(::JObject) {
    static jclassname = "LicenseInterfaceSingleton";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseInterfaceSingleton"];

    function initFields_LicenseInterfaceSingleton() {
    }

    function jinit_LicenseInterfaceSingleton_0() {
        if (::LicenseInterfaceSingleton.jclinitstate[0] != 3) ::jclinit(::LicenseInterfaceSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseInterfaceSingleton();
        return this;
    }
    function staticGet_licenseInterface() {
        if (::LicenseInterfaceSingleton.jclinitstate[0] != 3) {
            ::jclinit(::LicenseInterfaceSingleton);
            if (!("LicenseInterfaceSingleton.licenseInterface" in ::jstatic)) {
                ::jstatic["LicenseInterfaceSingleton.licenseInterface"] <- null;
                ::jstatic["LicenseInterfaceSingleton.licenseInterface"] <- ::AbeNoLicense.getInstance_0();
            }
        }
        return ::jstatic["LicenseInterfaceSingleton.licenseInterface"];
    }
    function staticSet_licenseInterface(value) {
        if (::LicenseInterfaceSingleton.jclinitstate[0] != 3) ::jclinit(::LicenseInterfaceSingleton);
        ::jstatic["LicenseInterfaceSingleton.licenseInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseInterfaceSingleton, ["licenseInterface"]);
    }
    

    function getInstance_0() {
        return ::LicenseInterfaceSingleton.staticGet_licenseInterface();
    }
    

    function init_1(licenseInterface) {
        if (::LicenseInterfaceSingleton.jclinitstate[0] != 3) ::jclinit(::LicenseInterfaceSingleton);
        if ((licenseInterface != null)) {
            ::LicenseInterfaceSingleton.staticSet_licenseInterface(licenseInterface);
        }
    }
}


