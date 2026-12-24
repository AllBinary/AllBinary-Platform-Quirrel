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
// package org.allbinary.logic.communication.http

::HttpData <- class(::JObject) {
    static jclassname = "HttpData";
    static jpackage = "org.allbinary.logic.communication.http";
    static jinterfaces = " ";
    static jclinitstate = [0, "HttpData"];
    EQUALS = null;
    PARAM_SEP = null;
    URL_PARAM_SEP = null;
    URL_LABEL = null;

    function initFields_HttpData() {
        ;
        ;
        ;
        this.URL_LABEL = "Url: ";
    }
    function staticGet_instance() {
        if (::HttpData.jclinitstate[0] != 3) {
            ::jclinit(::HttpData);
            if (!("HttpData.instance" in ::jstatic)) {
                ::jstatic["HttpData.instance"] <- null;
                ::jstatic["HttpData.instance"] <- ::HttpData().jinit_HttpData_0();
            }
        }
        return ::jstatic["HttpData.instance"];
    }
    function staticSet_instance(value) {
        if (::HttpData.jclinitstate[0] != 3) ::jclinit(::HttpData);
        ::jstatic["HttpData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HttpData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HttpData.staticGet_instance();
    }
    

    function jinit_HttpData_0() {
        if (::HttpData.jclinitstate[0] != 3) ::jclinit(::HttpData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HttpData();
        local commonSeps = ::CommonSeps.getInstance_0();
        this.EQUALS = commonSeps.EQUALS;
        this.PARAM_SEP = commonSeps.AMPERSAND;
        this.URL_PARAM_SEP = commonSeps.QUESTION;
        return this;
    }
}


