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

::NameSpaceRequestParamData <- class(::JObject) {
    static jclassname = "NameSpaceRequestParamData";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";

    function initFields_NameSpaceRequestParamData() {
    }
    function staticGet_NAME() {
        if (!("NameSpaceRequestParamData.NAME" in ::jstatic)) {
            ::jstatic["NameSpaceRequestParamData.NAME"] <- null;
            ::jstatic["NameSpaceRequestParamData.NAME"] <- "NAMESPACE_REQUESTDATA_NAME";
        }
        return ::jstatic["NameSpaceRequestParamData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["NameSpaceRequestParamData.NAME"] <- value;
        return value;
    };
    function staticGet_VALUE() {
        if (!("NameSpaceRequestParamData.VALUE" in ::jstatic)) {
            ::jstatic["NameSpaceRequestParamData.VALUE"] <- null;
            ::jstatic["NameSpaceRequestParamData.VALUE"] <- "INPUT_VALUE";
        }
        return ::jstatic["NameSpaceRequestParamData.VALUE"];
    }
    function staticSet_VALUE(value) {
        ::jstatic["NameSpaceRequestParamData.VALUE"] <- value;
        return value;
    };
    function staticGet_PROPERTIES() {
        if (!("NameSpaceRequestParamData.PROPERTIES" in ::jstatic)) {
            ::jstatic["NameSpaceRequestParamData.PROPERTIES"] <- null;
            ::jstatic["NameSpaceRequestParamData.PROPERTIES"] <- "_PROPERTIES_";
        }
        return ::jstatic["NameSpaceRequestParamData.PROPERTIES"];
    }
    function staticSet_PROPERTIES(value) {
        ::jstatic["NameSpaceRequestParamData.PROPERTIES"] <- value;
        return value;
    };
    function staticGet_SEP() {
        if (!("NameSpaceRequestParamData.SEP" in ::jstatic)) {
            ::jstatic["NameSpaceRequestParamData.SEP"] <- null;
            ::jstatic["NameSpaceRequestParamData.SEP"] <- "_DOT_";
        }
        return ::jstatic["NameSpaceRequestParamData.SEP"];
    }
    function staticSet_SEP(value) {
        ::jstatic["NameSpaceRequestParamData.SEP"] <- value;
        return value;
    };
    function staticGet_PROPERTIESSEPARATOR() {
        if (!("NameSpaceRequestParamData.PROPERTIESSEPARATOR" in ::jstatic)) {
            ::jstatic["NameSpaceRequestParamData.PROPERTIESSEPARATOR"] <- null;
            ::jstatic["NameSpaceRequestParamData.PROPERTIESSEPARATOR"] <- "_PROPDOT_";
        }
        return ::jstatic["NameSpaceRequestParamData.PROPERTIESSEPARATOR"];
    }
    function staticSet_PROPERTIESSEPARATOR(value) {
        ::jstatic["NameSpaceRequestParamData.PROPERTIESSEPARATOR"] <- value;
        return value;
    };
    function staticGet_DOCUMENT() {
        if (!("NameSpaceRequestParamData.DOCUMENT" in ::jstatic)) {
            ::jstatic["NameSpaceRequestParamData.DOCUMENT"] <- null;
            ::jstatic["NameSpaceRequestParamData.DOCUMENT"] <- "NAMESPACE_REQUESTDATA_DOCUMENT";
        }
        return ::jstatic["NameSpaceRequestParamData.DOCUMENT"];
    }
    function staticSet_DOCUMENT(value) {
        ::jstatic["NameSpaceRequestParamData.DOCUMENT"] <- value;
        return value;
    };
    

    function jinit_NameSpaceRequestParamData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NameSpaceRequestParamData();
        return this;
    }
}


