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
// package org.allbinary.globals

::Globals <- class(::JObject) {
    static jclassname = "Globals";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";
    static jclinitstate = [0, "Globals"];
    logUtil = null;

    function initFields_Globals() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::Globals.jclinitstate[0] != 3) {
            ::jclinit(::Globals);
            if (!("Globals.instance" in ::jstatic)) {
                ::jstatic["Globals.instance"] <- null;
                ::jstatic["Globals.instance"] <- ::Globals().jinit_Globals_0();
            }
        }
        return ::jstatic["Globals.instance"];
    }
    function staticSet_instance(value) {
        if (::Globals.jclinitstate[0] != 3) ::jclinit(::Globals);
        ::jstatic["Globals.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Globals, ["instance"]);
    }
    

    function getInstance_0() {
        return ::Globals.staticGet_instance();
    }
    

    function jinit_Globals_0() {
        if (::Globals.jclinitstate[0] != 3) ::jclinit(::Globals);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Globals();
        return this;
    }
    

    function init_2(classLoader, pathString) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local appUrlGlobals = ::AppUrlGlobals().jinit_AppUrlGlobals_0();
        appUrlGlobals.setWebappPath_1(pathString);
        ::URLGLOBALS.init_1(appUrlGlobals);
        ::WebappClassLoaderInfo.setLoader_1(classLoader);
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Setting Up AllBinary System Configuration Args: ");
        stringBuffer.append_1(pathString);
        stringBuffer.append_1(" ClassLoader: ");
        stringBuffer.append_1(::jcall(::jgetclass(classLoader), "getName_0"));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, commonStrings.INIT);
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (::jcall(stringValidationUtil, "isEmpty_1", pathString)) {
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1("No Path Provided. Using Process Path: ");
            stringBuffer.append_1(pathString);
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            stringBuffer.append_1(::CommonSeps.getInstance_0().EQUALS);
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, commonStrings.INIT);
        }
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1("Webapp Path Set To: ");
        stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, commonStrings.INIT);
    }
}


