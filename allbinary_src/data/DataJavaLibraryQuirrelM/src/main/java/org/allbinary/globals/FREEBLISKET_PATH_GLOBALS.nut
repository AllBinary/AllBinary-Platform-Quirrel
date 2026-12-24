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

::FREEBLISKET_PATH_GLOBALS <- class(::JObject) {
    static jclassname = "FREEBLISKET_PATH_GLOBALS";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";
    static jclinitstate = [0, "FREEBLISKET_PATH_GLOBALS"];
    INSTALLPATH = null;
    XSLPATH = null;
    TEMPLATEPATH = null;
    STYLEPATH = null;
    THEMEPATH = null;
    DBINITPATH = null;
    LINEDATAPATH = null;
    CONFIGURATIONPATH = null;
    USERCONFIGURATIONPATH = null;
    CONTEXTCONFIGURATIONPATH = null;
    LICENSEERRORPAGE = null;
    ERRORPAGE = null;

    function initFields_FREEBLISKET_PATH_GLOBALS() {
        ;
        ;
        this.TEMPLATEPATH = ("template" + ::AbPathData.getInstance_0().SEPARATOR);
        this.STYLEPATH = ((this.TEMPLATEPATH + "style") + ::AbPathData.getInstance_0().SEPARATOR);
        this.THEMEPATH = ((this.STYLEPATH + "theme") + ::AbPathData.getInstance_0().SEPARATOR);
        this.DBINITPATH = ((::PATH_GLOBALS.getInstance_0().INIT_PATH + "db") + ::AbPathData.getInstance_0().SEPARATOR);
        this.LINEDATAPATH = ((::PATH_GLOBALS.getInstance_0().INIT_PATH + "lineData") + ::AbPathData.getInstance_0().SEPARATOR);
        ;
        ;
        ;
        this.LICENSEERRORPAGE = "LicensingError.jsp";
        this.ERRORPAGE = "Error.jsp";
    }
    function staticGet_instance() {
        if (::FREEBLISKET_PATH_GLOBALS.jclinitstate[0] != 3) {
            ::jclinit(::FREEBLISKET_PATH_GLOBALS);
            if (!("FREEBLISKET_PATH_GLOBALS.instance" in ::jstatic)) {
                ::jstatic["FREEBLISKET_PATH_GLOBALS.instance"] <- null;
                ::jstatic["FREEBLISKET_PATH_GLOBALS.instance"] <- ::FREEBLISKET_PATH_GLOBALS().jinit_FREEBLISKET_PATH_GLOBALS_0();
            }
        }
        return ::jstatic["FREEBLISKET_PATH_GLOBALS.instance"];
    }
    function staticSet_instance(value) {
        if (::FREEBLISKET_PATH_GLOBALS.jclinitstate[0] != 3) ::jclinit(::FREEBLISKET_PATH_GLOBALS);
        ::jstatic["FREEBLISKET_PATH_GLOBALS.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FREEBLISKET_PATH_GLOBALS, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FREEBLISKET_PATH_GLOBALS.staticGet_instance();
    }
    

    function jinit_FREEBLISKET_PATH_GLOBALS_0() {
        if (::FREEBLISKET_PATH_GLOBALS.jclinitstate[0] != 3) ::jclinit(::FREEBLISKET_PATH_GLOBALS);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FREEBLISKET_PATH_GLOBALS();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("install");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        this.INSTALLPATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().INIT_PATH);
        stringBuffer.append_1("views");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        this.XSLPATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.XSLPATH);
        stringBuffer.append_1("configuration");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        this.CONFIGURATIONPATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.CONFIGURATIONPATH);
        stringBuffer.append_1("user");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        this.USERCONFIGURATIONPATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.CONFIGURATIONPATH);
        stringBuffer.append_1("context");
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        this.CONTEXTCONFIGURATIONPATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        return this;
    }
}


