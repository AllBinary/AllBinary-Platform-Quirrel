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

::AbeHttpRequestInfoData <- class(::JObject) {
    static jclassname = "AbeHttpRequestInfoData";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbeHttpRequestInfoData"];
    HTTP_USER_AGENT = null;
    REMOTE_ADDRESS = null;
    REMOTE_HOST = null;
    REMOTE_HOST_BY_ADDRESS = null;
    REMOTE_PORT = null;
    REQUEST_FILE_PATH = null;

    function initFields_AbeHttpRequestInfoData() {
        this.HTTP_USER_AGENT = "HTTP_USER_AGENT";
        this.REMOTE_ADDRESS = "REMOTE_ADDRESS";
        this.REMOTE_HOST = "REMOTE_HOST";
        this.REMOTE_HOST_BY_ADDRESS = "REMOTE_HOST_BY_ADDRESS";
        this.REMOTE_PORT = "REMOTE_PORT";
        this.REQUEST_FILE_PATH = "REQUEST_FILE_PATH";
    }
    function staticGet_instance() {
        if (::AbeHttpRequestInfoData.jclinitstate[0] != 3) {
            ::jclinit(::AbeHttpRequestInfoData);
            if (!("AbeHttpRequestInfoData.instance" in ::jstatic)) {
                ::jstatic["AbeHttpRequestInfoData.instance"] <- null;
                ::jstatic["AbeHttpRequestInfoData.instance"] <- ::AbeHttpRequestInfoData().jinit_AbeHttpRequestInfoData_0();
            }
        }
        return ::jstatic["AbeHttpRequestInfoData.instance"];
    }
    function staticSet_instance(value) {
        if (::AbeHttpRequestInfoData.jclinitstate[0] != 3) ::jclinit(::AbeHttpRequestInfoData);
        ::jstatic["AbeHttpRequestInfoData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbeHttpRequestInfoData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbeHttpRequestInfoData.staticGet_instance();
    }
    

    function jinit_AbeHttpRequestInfoData_0() {
        if (::AbeHttpRequestInfoData.jclinitstate[0] != 3) ::jclinit(::AbeHttpRequestInfoData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeHttpRequestInfoData();
        return this;
    }
}


