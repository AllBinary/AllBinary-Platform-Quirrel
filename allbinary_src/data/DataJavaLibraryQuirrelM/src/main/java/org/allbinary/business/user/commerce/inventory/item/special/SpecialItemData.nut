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
// package org.allbinary.business.user.commerce.inventory.item.special

::SpecialItemData <- class(::JObject) {
    static jclassname = "SpecialItemData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.special";
    static jinterfaces = " ";

    function initFields_SpecialItemData() {
    }

    function jinit_SpecialItemData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SpecialItemData();
        return this;
    }
    function staticGet_START_TIME() {
        if (!("SpecialItemData.START_TIME" in ::jstatic)) {
            ::jstatic["SpecialItemData.START_TIME"] <- null;
            ::jstatic["SpecialItemData.START_TIME"] <- "SPECIALITEM_START_TIME";
        }
        return ::jstatic["SpecialItemData.START_TIME"];
    }
    function staticSet_START_TIME(value) {
        ::jstatic["SpecialItemData.START_TIME"] <- value;
        return value;
    };
    function staticGet_END_TIME() {
        if (!("SpecialItemData.END_TIME" in ::jstatic)) {
            ::jstatic["SpecialItemData.END_TIME"] <- null;
            ::jstatic["SpecialItemData.END_TIME"] <- "SPECIALITEM_END_TIME";
        }
        return ::jstatic["SpecialItemData.END_TIME"];
    }
    function staticSet_END_TIME(value) {
        ::jstatic["SpecialItemData.END_TIME"] <- value;
        return value;
    };
}


