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

::LicenseUtil <- class(::JObject) {
    static jclassname = "LicenseUtil";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseUtil"];

    function initFields_LicenseUtil() {
    }

    function jinit_LicenseUtil_0() {
        if (::LicenseUtil.jclinitstate[0] != 3) ::jclinit(::LicenseUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseUtil();
        return this;
    }
    function staticGet_instance() {
        if (::LicenseUtil.jclinitstate[0] != 3) {
            ::jclinit(::LicenseUtil);
            if (!("LicenseUtil.instance" in ::jstatic)) {
                ::jstatic["LicenseUtil.instance"] <- null;
                ::jstatic["LicenseUtil.instance"] <- ::LicenseUtil().jinit_LicenseUtil_0();
            }
        }
        return ::jstatic["LicenseUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LicenseUtil.jclinitstate[0] != 3) ::jclinit(::LicenseUtil);
        ::jstatic["LicenseUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LicenseUtil.staticGet_instance();
    }
    

    function init_0() {
    }
    

    function isRunning_0() {
        return false;
    }
    

    function setRunning_1(running) {
    }
    

    function shouldWait_1(commandListener) {
        return this.isRunning_0();
    }
}


