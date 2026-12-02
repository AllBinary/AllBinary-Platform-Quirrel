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
// package org.allbinary.business.user.modules.admin.store.payment

::PaymentStoreAdminUserFactory <- class(::JObject) {
    static jclassname = "PaymentStoreAdminUserFactory";
    static jpackage = "org.allbinary.business.user.modules.admin.store.payment";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_PaymentStoreAdminUserFactory() {
    }
    

    function jinit_PaymentStoreAdminUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentStoreAdminUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::PaymentStoreAdminUser().jinit_PaymentStoreAdminUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::PaymentStoreAdminUser().jinit_PaymentStoreAdminUser_1(hashMap);
    }
}


