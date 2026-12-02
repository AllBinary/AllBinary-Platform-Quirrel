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

::RequestData <- class(::JObject) {
    static jclassname = "RequestData";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";

    function initFields_RequestData() {
    }
    function staticGet_REQUEST() {
        if (!("RequestData.REQUEST" in ::jstatic)) {
            ::jstatic["RequestData.REQUEST"] <- null;
            ::jstatic["RequestData.REQUEST"] <- "REQUESTDATA_REQUEST";
        }
        return ::jstatic["RequestData.REQUEST"];
    }
    function staticSet_REQUEST(value) {
        ::jstatic["RequestData.REQUEST"] <- value;
        return value;
    };
    function staticGet_PARAMETER() {
        if (!("RequestData.PARAMETER" in ::jstatic)) {
            ::jstatic["RequestData.PARAMETER"] <- null;
            ::jstatic["RequestData.PARAMETER"] <- "REQUESTDATA_PARAMETER";
        }
        return ::jstatic["RequestData.PARAMETER"];
    }
    function staticSet_PARAMETER(value) {
        ::jstatic["RequestData.PARAMETER"] <- value;
        return value;
    };
    function staticGet_VIEWS() {
        if (!("RequestData.VIEWS" in ::jstatic)) {
            ::jstatic["RequestData.VIEWS"] <- null;
            ::jstatic["RequestData.VIEWS"] <- "REQUESTDATA_VIEWS";
        }
        return ::jstatic["RequestData.VIEWS"];
    }
    function staticSet_VIEWS(value) {
        ::jstatic["RequestData.VIEWS"] <- value;
        return value;
    };
    function staticGet_VISITORS() {
        if (!("RequestData.VISITORS" in ::jstatic)) {
            ::jstatic["RequestData.VISITORS"] <- null;
            ::jstatic["RequestData.VISITORS"] <- "REQUESTDATA_VISITORS";
        }
        return ::jstatic["RequestData.VISITORS"];
    }
    function staticSet_VISITORS(value) {
        ::jstatic["RequestData.VISITORS"] <- value;
        return value;
    };
    

    function jinit_RequestData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RequestData();
        return this;
    }
}


