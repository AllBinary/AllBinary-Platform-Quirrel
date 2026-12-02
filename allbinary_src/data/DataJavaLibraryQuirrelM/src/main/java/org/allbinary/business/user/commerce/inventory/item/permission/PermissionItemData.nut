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
// package org.allbinary.business.user.commerce.inventory.item.permission

::PermissionItemData <- class(::JObject) {
    static jclassname = "PermissionItemData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.permission";
    static jinterfaces = " ";

    function initFields_PermissionItemData() {
    }

    function jinit_PermissionItemData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PermissionItemData();
        return this;
    }
    function staticGet_WHO() {
        if (!("PermissionItemData.WHO" in ::jstatic)) {
            ::jstatic["PermissionItemData.WHO"] <- null;
            ::jstatic["PermissionItemData.WHO"] <- "PERMISSIONSITEM_WHO";
        }
        return ::jstatic["PermissionItemData.WHO"];
    }
    function staticSet_WHO(value) {
        ::jstatic["PermissionItemData.WHO"] <- value;
        return value;
    };
    function staticGet_WHAT() {
        if (!("PermissionItemData.WHAT" in ::jstatic)) {
            ::jstatic["PermissionItemData.WHAT"] <- null;
            ::jstatic["PermissionItemData.WHAT"] <- "PERMISSIONSITEM_WHAT";
        }
        return ::jstatic["PermissionItemData.WHAT"];
    }
    function staticSet_WHAT(value) {
        ::jstatic["PermissionItemData.WHAT"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("PermissionItemData.TYPE" in ::jstatic)) {
            ::jstatic["PermissionItemData.TYPE"] <- null;
            ::jstatic["PermissionItemData.TYPE"] <- "PERMISSIONSITEM_TYPE";
        }
        return ::jstatic["PermissionItemData.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["PermissionItemData.TYPE"] <- value;
        return value;
    };
    function staticGet_START_TIME() {
        if (!("PermissionItemData.START_TIME" in ::jstatic)) {
            ::jstatic["PermissionItemData.START_TIME"] <- null;
            ::jstatic["PermissionItemData.START_TIME"] <- "PERMISSIONSITEM_START_TIME";
        }
        return ::jstatic["PermissionItemData.START_TIME"];
    }
    function staticSet_START_TIME(value) {
        ::jstatic["PermissionItemData.START_TIME"] <- value;
        return value;
    };
    function staticGet_END_TIME() {
        if (!("PermissionItemData.END_TIME" in ::jstatic)) {
            ::jstatic["PermissionItemData.END_TIME"] <- null;
            ::jstatic["PermissionItemData.END_TIME"] <- "PERMISSIONSITEM_END_TIME";
        }
        return ::jstatic["PermissionItemData.END_TIME"];
    }
    function staticSet_END_TIME(value) {
        ::jstatic["PermissionItemData.END_TIME"] <- value;
        return value;
    };
    function staticGet_REMOTE_ADDR() {
        if (!("PermissionItemData.REMOTE_ADDR" in ::jstatic)) {
            ::jstatic["PermissionItemData.REMOTE_ADDR"] <- null;
            ::jstatic["PermissionItemData.REMOTE_ADDR"] <- "PERMISSIONSITEM_REMOTE_ADDR";
        }
        return ::jstatic["PermissionItemData.REMOTE_ADDR"];
    }
    function staticSet_REMOTE_ADDR(value) {
        ::jstatic["PermissionItemData.REMOTE_ADDR"] <- value;
        return value;
    };
}


