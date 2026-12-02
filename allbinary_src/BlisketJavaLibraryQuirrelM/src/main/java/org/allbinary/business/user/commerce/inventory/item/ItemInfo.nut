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

::ItemInfo <- class(::JObject) {
    static jclassname = "ItemInfo";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " ";
    type_ = null;
    view = null;
    data = null;
    creationDate = null;
    lastModified = null;

    function initFields_ItemInfo() {
        this.type_ = null;
        this.view = null;
        this.data = null;
        this.creationDate = null;
        this.lastModified = null;
    }
    

    function jinit_ItemInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemInfo();
        return this;
    }
}


