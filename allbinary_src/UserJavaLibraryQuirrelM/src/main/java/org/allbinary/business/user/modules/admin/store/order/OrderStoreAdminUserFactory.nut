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
// package org.allbinary.business.user.modules.admin.store.order

::OrderStoreAdminUserFactory <- class(::JObject) {
    static jclassname = "OrderStoreAdminUserFactory";
    static jpackage = "org.allbinary.business.user.modules.admin.store.order";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_OrderStoreAdminUserFactory() {
    }
    

    function jinit_OrderStoreAdminUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderStoreAdminUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::OrderStoreAdminUser().jinit_OrderStoreAdminUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::OrderStoreAdminUser().jinit_OrderStoreAdminUser_1(hashMap);
    }
}


