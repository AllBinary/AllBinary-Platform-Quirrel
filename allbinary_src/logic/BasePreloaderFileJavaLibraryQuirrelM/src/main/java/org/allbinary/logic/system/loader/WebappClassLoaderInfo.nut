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

    function initFields_WebappClassLoaderInfo() {
    }
    function staticGet_classLoader() {
        if (!("WebappClassLoaderInfo.classLoader" in ::jstatic)) {
            ::jstatic["WebappClassLoaderInfo.classLoader"] <- null;
            ::jstatic["WebappClassLoaderInfo.classLoader"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["WebappClassLoaderInfo.classLoader"];
    }
    function staticSet_classLoader(value) {
        ::jstatic["WebappClassLoaderInfo.classLoader"] <- value;
        return value;
    };
    

    function jinit_WebappClassLoaderInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WebappClassLoaderInfo();
        return this;
    }
    

    function setLoader_1(classLoader) {
        ::WebappClassLoaderInfo.staticSet_classLoader(classLoader);
    }
    

    function getLoader_0() {
        return ::WebappClassLoaderInfo.staticGet_classLoader();
    }
}


