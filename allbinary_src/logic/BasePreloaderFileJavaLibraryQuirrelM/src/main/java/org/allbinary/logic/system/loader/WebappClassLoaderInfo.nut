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
// package org.allbinary.logic.system.loader

::WebappClassLoaderInfo <- class(::JObject) {
    static jclassname = "WebappClassLoaderInfo";
    static jpackage = "org.allbinary.logic.system.loader";
    static jinterfaces = " ";
    static jclinitstate = [0, "WebappClassLoaderInfo"];

    function initFields_WebappClassLoaderInfo() {
    }
    function staticGet_classLoader() {
        if (::WebappClassLoaderInfo.jclinitstate[0] != 3) {
            ::jclinit(::WebappClassLoaderInfo);
            if (!("WebappClassLoaderInfo.classLoader" in ::jstatic)) {
                ::jstatic["WebappClassLoaderInfo.classLoader"] <- null;
                ::jstatic["WebappClassLoaderInfo.classLoader"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["WebappClassLoaderInfo.classLoader"];
    }
    function staticSet_classLoader(value) {
        if (::WebappClassLoaderInfo.jclinitstate[0] != 3) ::jclinit(::WebappClassLoaderInfo);
        ::jstatic["WebappClassLoaderInfo.classLoader"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WebappClassLoaderInfo, ["classLoader"]);
    }
    

    function jinit_WebappClassLoaderInfo_0() {
        if (::WebappClassLoaderInfo.jclinitstate[0] != 3) ::jclinit(::WebappClassLoaderInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WebappClassLoaderInfo();
        return this;
    }
    

    function setLoader_1(classLoader) {
        if (::WebappClassLoaderInfo.jclinitstate[0] != 3) ::jclinit(::WebappClassLoaderInfo);
        ::WebappClassLoaderInfo.staticSet_classLoader(classLoader);
    }
    

    function getLoader_0() {
        if (::WebappClassLoaderInfo.jclinitstate[0] != 3) ::jclinit(::WebappClassLoaderInfo);
        return ::WebappClassLoaderInfo.staticGet_classLoader();
    }
}


