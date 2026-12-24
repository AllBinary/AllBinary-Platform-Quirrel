/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.io.file

::FileUnamedUtil <- class(::JObject) {
    static jclassname = "FileUnamedUtil";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileUnamedUtil"];
    commonSeps = null;

    function initFields_FileUnamedUtil() {
        this.commonSeps = ::CommonSeps.getInstance_0();
    }

    function jinit_FileUnamedUtil_0() {
        if (::FileUnamedUtil.jclinitstate[0] != 3) ::jclinit(::FileUnamedUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileUnamedUtil();
        return this;
    }
    function staticGet_instance() {
        if (::FileUnamedUtil.jclinitstate[0] != 3) {
            ::jclinit(::FileUnamedUtil);
            if (!("FileUnamedUtil.instance" in ::jstatic)) {
                ::jstatic["FileUnamedUtil.instance"] <- null;
                ::jstatic["FileUnamedUtil.instance"] <- ::FileUnamedUtil().jinit_FileUnamedUtil_0();
            }
        }
        return ::jstatic["FileUnamedUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FileUnamedUtil.jclinitstate[0] != 3) ::jclinit(::FileUnamedUtil);
        ::jstatic["FileUnamedUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileUnamedUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileUnamedUtil.staticGet_instance();
    }
    

    function process_1(string) {
        local simplifiedString = ::jcall(string, "toLowerCase_0");
        simplifiedString = ::jcall(simplifiedString, "replace_2", this.commonSeps.SPACE, this.commonSeps.UNDERSCORE);
        simplifiedString = ::jcall(simplifiedString, "replace_2", this.commonSeps.DASH, this.commonSeps.UNDERSCORE);
        return simplifiedString;
    }
}


