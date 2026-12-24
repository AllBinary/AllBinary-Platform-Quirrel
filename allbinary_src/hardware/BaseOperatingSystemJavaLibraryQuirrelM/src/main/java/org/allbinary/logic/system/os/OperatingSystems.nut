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

::OperatingSystems <- class(::JObject) {
    static jclassname = "OperatingSystems";
    static jpackage = "org.allbinary.logic.system.os";
    static jinterfaces = " ";
    static jclinitstate = [0, "OperatingSystems"];
    LINUX = null;
    WINDOWS = null;
    SOLARIS = null;
    WINDOWS2000 = null;
    WINDOWS_NT = null;
    WINDOWS_10 = null;
    WINDOWS_11 = null;
    WINDOWS_VISTA = null;
    WINDOWS_XP = null;
    ANDROID = null;
    HARMONY = null;
    unknownSpecificOSAllowed = false;

    function initFields_OperatingSystems() {
        this.LINUX = "Linux";
        this.WINDOWS = "Windows";
        this.SOLARIS = "Solaris";
        this.WINDOWS2000 = "Windows 2000";
        this.WINDOWS_NT = "Windows NT";
        this.WINDOWS_10 = "Windows 10";
        this.WINDOWS_11 = "Windows 11";
        this.WINDOWS_VISTA = "Windows Vista";
        this.WINDOWS_XP = "Windows XP";
        this.ANDROID = this.LINUX;
        this.HARMONY = "HarmonyOS";
        this.unknownSpecificOSAllowed = true;
    }
    function staticGet_instance() {
        if (::OperatingSystems.jclinitstate[0] != 3) {
            ::jclinit(::OperatingSystems);
            if (!("OperatingSystems.instance" in ::jstatic)) {
                ::jstatic["OperatingSystems.instance"] <- null;
                ::jstatic["OperatingSystems.instance"] <- ::OperatingSystems().jinit_OperatingSystems_0();
            }
        }
        return ::jstatic["OperatingSystems.instance"];
    }
    function staticSet_instance(value) {
        if (::OperatingSystems.jclinitstate[0] != 3) ::jclinit(::OperatingSystems);
        ::jstatic["OperatingSystems.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OperatingSystems, ["instance"]);
    }
    

    function jinit_OperatingSystems_0() {
        if (::OperatingSystems.jclinitstate[0] != 3) ::jclinit(::OperatingSystems);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OperatingSystems();
        return this;
    }
    

    function isUnknownSpecificOSAllowed_0() {
        return this.unknownSpecificOSAllowed;
    }
    

    function setUnknownSpecificOSAllowed_1(aUnknownSpecificOSAllowed) {
        this.unknownSpecificOSAllowed = aUnknownSpecificOSAllowed;
    }
    

    function getInstance_0() {
        return ::OperatingSystems.staticGet_instance();
    }
}


