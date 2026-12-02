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
// package org.allbinary.data.tables.user.address.billing

::BillingAddressesEntity <- class(::StreetAddressesEntity) {
    static jclassname = "BillingAddressesEntity";
    static jpackage = "org.allbinary.data.tables.user.address.billing";
    static jinterfaces = " ";
    TABLENAME = null;

    function initFields_BillingAddressesEntity() {
        this.TABLENAME = "billing";
    }
    

    function jinit_BillingAddressesEntity_1(userName) {
        ::StreetAddressesEntity.jinit_StreetAddressesEntity_1.call(this, userName);
        this.initFields_BillingAddressesEntity();
        this.setTableName_1(this.TABLENAME);
        return this;
    }
}


