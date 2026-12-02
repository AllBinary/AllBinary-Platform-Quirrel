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
// package org.allbinary.business.user.role

::UserRoleData <- class(::JObject) {
    static jclassname = "UserRoleData";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";

    function initFields_UserRoleData() {
    }
    function staticGet_NAME() {
        if (!("UserRoleData.NAME" in ::jstatic)) {
            ::jstatic["UserRoleData.NAME"] <- null;
            ::jstatic["UserRoleData.NAME"] <- "ROLE";
        }
        return ::jstatic["UserRoleData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["UserRoleData.NAME"] <- value;
        return value;
    };
    

    function jinit_UserRoleData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserRoleData();
        return this;
    }
}


