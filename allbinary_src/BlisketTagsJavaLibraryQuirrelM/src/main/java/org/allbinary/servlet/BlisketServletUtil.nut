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
// package org.allbinary.servlet

::BlisketServletUtil <- class(::JObject) {
    static jclassname = "BlisketServletUtil";
    static jpackage = "org.allbinary.servlet";
    static jinterfaces = " ";
    static jclinitstate = [0, "BlisketServletUtil"];

    function initFields_BlisketServletUtil() {
    }

    function jinit_BlisketServletUtil_0() {
        if (::BlisketServletUtil.jclinitstate[0] != 3) ::jclinit(::BlisketServletUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BlisketServletUtil();
        return this;
    }
    function staticGet_instance() {
        if (::BlisketServletUtil.jclinitstate[0] != 3) {
            ::jclinit(::BlisketServletUtil);
            if (!("BlisketServletUtil.instance" in ::jstatic)) {
                ::jstatic["BlisketServletUtil.instance"] <- null;
                ::jstatic["BlisketServletUtil.instance"] <- ::BlisketServletUtil().jinit_BlisketServletUtil_0();
            }
        }
        return ::jstatic["BlisketServletUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BlisketServletUtil.jclinitstate[0] != 3) ::jclinit(::BlisketServletUtil);
        ::jstatic["BlisketServletUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BlisketServletUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BlisketServletUtil.staticGet_instance();
    }
    

    function init_1(request) {
        local urlGlobals = ::AppUrlGlobals().jinit_AppUrlGlobals_0();
        urlGlobals.setWebappPath_1(request.getServletContext_0().getRealPath_1(::AbPathData.getInstance_0().SEPARATOR));
        ::URLGLOBALS.init_1(urlGlobals);
        ::WebappClassLoaderInfo.setLoader_1(::jcall(::jgetclass(this), "getClassLoader_0"));
    }
}


