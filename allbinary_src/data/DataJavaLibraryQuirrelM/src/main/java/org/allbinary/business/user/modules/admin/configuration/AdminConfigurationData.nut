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
// package org.allbinary.business.user.modules.admin.configuration

::AdminConfigurationData <- class(::JObject) {
    static jclassname = "AdminConfigurationData";
    static jpackage = "org.allbinary.business.user.modules.admin.configuration";
    static jinterfaces = " ";

    function initFields_AdminConfigurationData() {
    }

    function jinit_AdminConfigurationData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminConfigurationData();
        return this;
    }
    function staticGet_CONTEXTNAME() {
        if (!("AdminConfigurationData.CONTEXTNAME" in ::jstatic)) {
            ::jstatic["AdminConfigurationData.CONTEXTNAME"] <- null;
            ::jstatic["AdminConfigurationData.CONTEXTNAME"] <- "Admin";
        }
        return ::jstatic["AdminConfigurationData.CONTEXTNAME"];
    }
    function staticSet_CONTEXTNAME(value) {
        ::jstatic["AdminConfigurationData.CONTEXTNAME"] <- value;
        return value;
    };
}


