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
// package org.allbinary.business.user.modules.admin.store.product

::ProductStoreAdminUserFactory <- class(::JObject) {
    static jclassname = "ProductStoreAdminUserFactory";
    static jpackage = "org.allbinary.business.user.modules.admin.store.product";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_ProductStoreAdminUserFactory() {
    }
    

    function jinit_ProductStoreAdminUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProductStoreAdminUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::ProductStoreAdminUser().jinit_ProductStoreAdminUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::ProductStoreAdminUser().jinit_ProductStoreAdminUser_1(hashMap);
    }
}


