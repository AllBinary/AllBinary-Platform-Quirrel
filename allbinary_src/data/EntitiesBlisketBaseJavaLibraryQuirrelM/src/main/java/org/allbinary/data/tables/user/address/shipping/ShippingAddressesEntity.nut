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
// package org.allbinary.data.tables.user.address.shipping

::ShippingAddressesEntity <- class(::StreetAddressesEntity) {
    static jclassname = "ShippingAddressesEntity";
    static jpackage = "org.allbinary.data.tables.user.address.shipping";
    static jinterfaces = " ";
    TABLENAME = null;

    function initFields_ShippingAddressesEntity() {
        this.TABLENAME = "shipping";
    }
    

    function jinit_ShippingAddressesEntity_1(userName) {
        ::StreetAddressesEntity.jinit_StreetAddressesEntity_1.call(this, userName);
        this.initFields_ShippingAddressesEntity();
        this.setTableName_1(this.TABLENAME);
        return this;
    }
}


