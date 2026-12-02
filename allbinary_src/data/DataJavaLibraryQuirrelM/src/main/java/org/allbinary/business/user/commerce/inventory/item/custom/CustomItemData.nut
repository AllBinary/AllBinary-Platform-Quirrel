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
// package org.allbinary.business.user.commerce.inventory.item.custom

::CustomItemData <- class(::JObject) {
    static jclassname = "CustomItemData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.custom";
    static jinterfaces = " ";

    function initFields_CustomItemData() {
    }

    function jinit_CustomItemData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomItemData();
        return this;
    }
    function staticGet_PACKAGE() {
        if (!("CustomItemData.PACKAGE" in ::jstatic)) {
            ::jstatic["CustomItemData.PACKAGE"] <- null;
            ::jstatic["CustomItemData.PACKAGE"] <- "CUSTOMITEM_PACKAGE";
        }
        return ::jstatic["CustomItemData.PACKAGE"];
    }
    function staticSet_PACKAGE(value) {
        ::jstatic["CustomItemData.PACKAGE"] <- value;
        return value;
    };
}


