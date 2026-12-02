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
// package org.allbinary.business.user.commerce.inventory.item

::ItemData <- class(::JObject) {
    static jclassname = "ItemData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " ";

    function initFields_ItemData() {
    }

    function jinit_ItemData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemData();
        return this;
    }
    function staticGet_ITEM() {
        if (!("ItemData.ITEM" in ::jstatic)) {
            ::jstatic["ItemData.ITEM"] <- null;
            ::jstatic["ItemData.ITEM"] <- "ITEM";
        }
        return ::jstatic["ItemData.ITEM"];
    }
    function staticSet_ITEM(value) {
        ::jstatic["ItemData.ITEM"] <- value;
        return value;
    };
}


