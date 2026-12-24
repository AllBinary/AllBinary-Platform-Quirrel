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

::AbeNoLicense <- class(::JObject) {
    static jclassname = "AbeNoLicense";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " AbeLicenseInterface ";
    static jclinitstate = [0, "AbeNoLicense"];
    serverVector = null;

    function initFields_AbeNoLicense() {
        this.serverVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_abeNoLicense() {
        if (::AbeNoLicense.jclinitstate[0] != 3) {
            ::jclinit(::AbeNoLicense);
            if (!("AbeNoLicense.abeNoLicense" in ::jstatic)) {
                ::jstatic["AbeNoLicense.abeNoLicense"] <- null;
                ::jstatic["AbeNoLicense.abeNoLicense"] <- ::AbeNoLicense().jinit_AbeNoLicense_0();
            }
        }
        return ::jstatic["AbeNoLicense.abeNoLicense"];
    }
    function staticSet_abeNoLicense(value) {
        if (::AbeNoLicense.jclinitstate[0] != 3) ::jclinit(::AbeNoLicense);
        ::jstatic["AbeNoLicense.abeNoLicense"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbeNoLicense, ["abeNoLicense"]);
    }
    

    function jinit_AbeNoLicense_0() {
        if (::AbeNoLicense.jclinitstate[0] != 3) ::jclinit(::AbeNoLicense);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeNoLicense();
        return this;
    }
    

    function getInstance_0() {
        return ::AbeNoLicense.staticGet_abeNoLicense();
    }
    

    function hasKey_0() {
        return false;
    }
    

    function getKey_1(keyName) {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getLicenseId_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getSpecial_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getServers_0() {
        return this.serverVector;
    }
    

    function isValid_0() {
        return false;
    }
    

    function getLicenseType_0() {
        return ::LicenseTypeFactory.getInstance_0().UNKNOWN;
    }
}


