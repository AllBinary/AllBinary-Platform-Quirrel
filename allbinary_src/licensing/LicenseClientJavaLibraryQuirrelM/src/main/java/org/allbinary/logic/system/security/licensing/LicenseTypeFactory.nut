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

::LicenseTypeFactory <- class(::JObject) {
    static jclassname = "LicenseTypeFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseTypeFactory"];
    UNKNOWN = null;
    DEMO = null;
    NORMAL = null;

    function initFields_LicenseTypeFactory() {
        this.UNKNOWN = ::LicenseType().jinit_LicenseType_1(::CommonStrings.getInstance_0().UNKNOWN);
        this.DEMO = ::LicenseType().jinit_LicenseType_1("Demo");
        this.NORMAL = ::LicenseType().jinit_LicenseType_1("Normal");
    }

    function jinit_LicenseTypeFactory_0() {
        if (::LicenseTypeFactory.jclinitstate[0] != 3) ::jclinit(::LicenseTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::LicenseTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::LicenseTypeFactory);
            if (!("LicenseTypeFactory.instance" in ::jstatic)) {
                ::jstatic["LicenseTypeFactory.instance"] <- null;
                ::jstatic["LicenseTypeFactory.instance"] <- ::LicenseTypeFactory().jinit_LicenseTypeFactory_0();
            }
        }
        return ::jstatic["LicenseTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LicenseTypeFactory.jclinitstate[0] != 3) ::jclinit(::LicenseTypeFactory);
        ::jstatic["LicenseTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LicenseTypeFactory.staticGet_instance();
    }
    

    function getInstance_1(name) {
        if ((::jcall(::jcall(this.DEMO, "getName_0"), "compareTo_1", name) == 0)) {
            return this.DEMO;
        } else if ((::jcall(::jcall(this.NORMAL, "getName_0"), "compareTo_1", name) == 0)) {
            return this.NORMAL;
        }
        return this.UNKNOWN;
    }
}


