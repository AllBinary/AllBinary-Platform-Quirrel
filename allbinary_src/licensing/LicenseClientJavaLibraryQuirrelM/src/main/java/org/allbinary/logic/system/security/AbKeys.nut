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
// package org.allbinary.logic.system.security

::AbKeys <- class(::JObject) {
    static jclassname = "AbKeys";
    static jpackage = "org.allbinary.logic.system.security";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbKeys"];
    logUtil = null;

    function initFields_AbKeys() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::AbKeys.jclinitstate[0] != 3) {
            ::jclinit(::AbKeys);
            if (!("AbKeys.instance" in ::jstatic)) {
                ::jstatic["AbKeys.instance"] <- null;
                ::jstatic["AbKeys.instance"] <- ::AbKeys().jinit_AbKeys_0();
            }
        }
        return ::jstatic["AbKeys.instance"];
    }
    function staticSet_instance(value) {
        if (::AbKeys.jclinitstate[0] != 3) ::jclinit(::AbKeys);
        ::jstatic["AbKeys.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbKeys, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbKeys.staticGet_instance();
    }
    

    function jinit_AbKeys_0() {
        if (::AbKeys.jclinitstate[0] != 3) ::jclinit(::AbKeys);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbKeys();
        return this;
    }
    

    function getKey_2(abeClientInformation, keyName) {
        try {
            this.logUtil.putF_3(("Getting Key: " + keyName), this, "getKey");
            if (((((::jcall(keyName, "compareTo_1", "DirectX 8") == 0) || (::jcall(keyName, "compareTo_1", "DirectX") == 0)) || (::jcall(keyName, "compareTo_1", "Low Level") == 0)) || (::jcall(keyName, "compareTo_1", "System Drivers") == 0))) {
                return "Temp For Input Library";
            }
            return ::AbeLicenseInterfaceFactory.getInstance_0().getLicenseInstance_1(abeClientInformation).getKey_1(keyName);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Licensing Failure", this, "getKey()", e);
            throw ::LicensingException().jinit_LicensingException_1("Unknown License Failure");
            } else {
                throw jcaught0;
            }
        }
    }
}


