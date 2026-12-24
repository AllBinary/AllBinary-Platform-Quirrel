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

::PATH_GLOBALS <- class(::JObject) {
    static jclassname = "PATH_GLOBALS";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";
    static jclinitstate = [0, "PATH_GLOBALS"];
    DATA_PATH = null;
    INIT_PATH = null;
    VIEWS_PATH = null;
    LOG_PATH = null;
    BACKUP_PATH = null;

    function initFields_PATH_GLOBALS() {
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::PATH_GLOBALS.jclinitstate[0] != 3) {
            ::jclinit(::PATH_GLOBALS);
            if (!("PATH_GLOBALS.instance" in ::jstatic)) {
                ::jstatic["PATH_GLOBALS.instance"] <- null;
                ::jstatic["PATH_GLOBALS.instance"] <- ::PATH_GLOBALS().jinit_PATH_GLOBALS_0();
            }
        }
        return ::jstatic["PATH_GLOBALS.instance"];
    }
    function staticSet_instance(value) {
        if (::PATH_GLOBALS.jclinitstate[0] != 3) ::jclinit(::PATH_GLOBALS);
        ::jstatic["PATH_GLOBALS.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PATH_GLOBALS, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PATH_GLOBALS.staticGet_instance();
    }
    

    function jinit_PATH_GLOBALS_0() {
        if (::PATH_GLOBALS.jclinitstate[0] != 3) ::jclinit(::PATH_GLOBALS);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PATH_GLOBALS();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local abPathData = ::AbPathData.getInstance_0();
        stringBuffer.append_1("data");
        stringBuffer.append_1(abPathData.SEPARATOR);
        this.DATA_PATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.DATA_PATH);
        stringBuffer.append_1(::CommonStrings.getInstance_0().INIT);
        stringBuffer.append_1(abPathData.SEPARATOR);
        this.INIT_PATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.DATA_PATH);
        stringBuffer.append_1("log");
        stringBuffer.append_1(abPathData.SEPARATOR);
        this.LOG_PATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.DATA_PATH);
        stringBuffer.append_1("backup");
        stringBuffer.append_1(abPathData.SEPARATOR);
        this.BACKUP_PATH = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.INIT_PATH);
        stringBuffer.append_1("views");
        stringBuffer.append_1(abPathData.SEPARATOR);
        this.VIEWS_PATH = ::jcall(stringBuffer, "toString_0");
        return this;
    }
}


