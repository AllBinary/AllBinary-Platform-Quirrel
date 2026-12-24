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
// package org.allbinary.logic.io.path

::AbPathUtil <- class(::JObject) {
    static jclassname = "AbPathUtil";
    static jpackage = "org.allbinary.logic.io.path";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbPathUtil"];
    NO_ABPATH = null;

    function initFields_AbPathUtil() {
        this.NO_ABPATH = ::AbPath.createAbPath_0();
    }

    function jinit_AbPathUtil_0() {
        if (::AbPathUtil.jclinitstate[0] != 3) ::jclinit(::AbPathUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbPathUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AbPathUtil.jclinitstate[0] != 3) {
            ::jclinit(::AbPathUtil);
            if (!("AbPathUtil.instance" in ::jstatic)) {
                ::jstatic["AbPathUtil.instance"] <- null;
                ::jstatic["AbPathUtil.instance"] <- ::AbPathUtil().jinit_AbPathUtil_0();
            }
        }
        return ::jstatic["AbPathUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AbPathUtil.jclinitstate[0] != 3) ::jclinit(::AbPathUtil);
        ::jstatic["AbPathUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbPathUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbPathUtil.staticGet_instance();
    }
}


