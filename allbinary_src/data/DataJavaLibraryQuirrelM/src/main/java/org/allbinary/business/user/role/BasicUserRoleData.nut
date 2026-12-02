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

::BasicUserRoleData <- class(::JObject) {
    static jclassname = "BasicUserRoleData";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";

    function initFields_BasicUserRoleData() {
    }
    function staticGet_NAME() {
        if (!("BasicUserRoleData.NAME" in ::jstatic)) {
            ::jstatic["BasicUserRoleData.NAME"] <- null;
            ::jstatic["BasicUserRoleData.NAME"] <- "BASIC_USER_ROLE_NAME";
        }
        return ::jstatic["BasicUserRoleData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["BasicUserRoleData.NAME"] <- value;
        return value;
    };
    

    function jinit_BasicUserRoleData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicUserRoleData();
        return this;
    }
}


