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
// package org.allbinary.business.user.modules.admin.store.order.ship

::ShipOrderStoreAdminUserFactory <- class(::JObject) {
    static jclassname = "ShipOrderStoreAdminUserFactory";
    static jpackage = "org.allbinary.business.user.modules.admin.store.order.ship";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_ShipOrderStoreAdminUserFactory() {
    }
    

    function jinit_ShipOrderStoreAdminUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShipOrderStoreAdminUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::ShipOrderStoreAdminUser().jinit_ShipOrderStoreAdminUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::ShipOrderStoreAdminUser().jinit_ShipOrderStoreAdminUser_1(hashMap);
    }
}


