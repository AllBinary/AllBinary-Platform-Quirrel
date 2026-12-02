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

::MultipartRequestParamsData <- class(::JObject) {
    static jclassname = "MultipartRequestParamsData";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";

    function initFields_MultipartRequestParamsData() {
    }
    function staticGet_HASHMAP() {
        if (!("MultipartRequestParamsData.HASHMAP" in ::jstatic)) {
            ::jstatic["MultipartRequestParamsData.HASHMAP"] <- null;
            ::jstatic["MultipartRequestParamsData.HASHMAP"] <- "MULTIPART_REQUEST_HASHMAP";
        }
        return ::jstatic["MultipartRequestParamsData.HASHMAP"];
    }
    function staticSet_HASHMAP(value) {
        ::jstatic["MultipartRequestParamsData.HASHMAP"] <- value;
        return value;
    };
    

    function jinit_MultipartRequestParamsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MultipartRequestParamsData();
        return this;
    }
}


