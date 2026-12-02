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
// package org.allbinary.business.init.db

::InventoryDbInitInfo <- class(::DbInitInfo) {
    static jclassname = "InventoryDbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_InventoryDbInitInfo() {
    }
    function staticGet_INITFILE() {
        if (!("InventoryDbInitInfo.INITFILE" in ::jstatic)) {
            ::jstatic["InventoryDbInitInfo.INITFILE"] <- null;
            ::jstatic["InventoryDbInitInfo.INITFILE"] <- "inventorydbinitdata.dat";
        }
        return ::jstatic["InventoryDbInitInfo.INITFILE"];
    }
    function staticSet_INITFILE(value) {
        ::jstatic["InventoryDbInitInfo.INITFILE"] <- value;
        return value;
    };
    

    function jinit_InventoryDbInitInfo_0() {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::InventoryDbInitInfo.staticGet_INITFILE(), true);
        this.initFields_InventoryDbInitInfo();
        return this;
    }
    

    function jinit_InventoryDbInitInfo_1(read) {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, ::InventoryDbInitInfo.staticGet_INITFILE(), read);
        this.initFields_InventoryDbInitInfo();
        return this;
    }
}


