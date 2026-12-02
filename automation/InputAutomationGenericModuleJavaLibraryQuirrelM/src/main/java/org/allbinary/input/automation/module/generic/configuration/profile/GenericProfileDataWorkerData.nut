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
// package org.allbinary.input.automation.module.generic.configuration.profile

::GenericProfileDataWorkerData <- class(::JObject) {
    static jclassname = "GenericProfileDataWorkerData";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile";
    static jinterfaces = " ";

    function initFields_GenericProfileDataWorkerData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileDataWorkerData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileDataWorkerData.NAME"] <- null;
            ::jstatic["GenericProfileDataWorkerData.NAME"] <- "GENERIC_PROFILE_DATA_WORKER_NAME";
        }
        return ::jstatic["GenericProfileDataWorkerData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileDataWorkerData.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericProfileDataWorkerData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileDataWorkerData();
        return this;
    }
}


