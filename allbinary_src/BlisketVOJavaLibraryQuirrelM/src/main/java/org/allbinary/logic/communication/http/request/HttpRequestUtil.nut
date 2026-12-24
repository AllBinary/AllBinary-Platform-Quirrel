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
// package org.allbinary.logic.communication.http.request

::HttpRequestUtil <- class(::JObject) {
    static jclassname = "HttpRequestUtil";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    static jclinitstate = [0, "HttpRequestUtil"];

    function initFields_HttpRequestUtil() {
    }
    function staticGet_instance() {
        if (::HttpRequestUtil.jclinitstate[0] != 3) {
            ::jclinit(::HttpRequestUtil);
            if (!("HttpRequestUtil.instance" in ::jstatic)) {
                ::jstatic["HttpRequestUtil.instance"] <- null;
                ::jstatic["HttpRequestUtil.instance"] <- ::HttpRequestUtil().jinit_HttpRequestUtil_0();
            }
        }
        return ::jstatic["HttpRequestUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::HttpRequestUtil.jclinitstate[0] != 3) ::jclinit(::HttpRequestUtil);
        ::jstatic["HttpRequestUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HttpRequestUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HttpRequestUtil.staticGet_instance();
    }
    

    function jinit_HttpRequestUtil_0() {
        if (::HttpRequestUtil.jclinitstate[0] != 3) ::jclinit(::HttpRequestUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HttpRequestUtil();
        return this;
    }
    

    function getLastSeparatorIndex_1(requestPath) {
        local beginIndex = ::jcall(requestPath, "lastIndexOf_1", ::AbPathData.getInstance_0().SEPARATOR);
        if ((beginIndex < 0)) {
            beginIndex = ::jcall(requestPath, "lastIndexOf_1", "\\");
        }
        return beginIndex;
    }
    

    function generateFileName_1(requestPath) {
        local beginIndex = this.getLastSeparatorIndex_1(requestPath);
        if ((beginIndex < 0)) {
            return requestPath;
        } else {
            return ::jcall(requestPath, "substring_1", ::jint(beginIndex + 1));
        }
    }
}


