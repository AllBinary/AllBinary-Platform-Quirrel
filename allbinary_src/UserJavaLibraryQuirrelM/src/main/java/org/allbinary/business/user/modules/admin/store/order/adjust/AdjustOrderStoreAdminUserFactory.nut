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
// package org.allbinary.business.user.modules.admin.store.order.adjust

::AdjustOrderStoreAdminUserFactory <- class(::JObject) {
    static jclassname = "AdjustOrderStoreAdminUserFactory";
    static jpackage = "org.allbinary.business.user.modules.admin.store.order.adjust";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_AdjustOrderStoreAdminUserFactory() {
    }
    

    function jinit_AdjustOrderStoreAdminUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdjustOrderStoreAdminUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::AdjustOrderStoreAdminUser().jinit_AdjustOrderStoreAdminUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::AdjustOrderStoreAdminUser().jinit_AdjustOrderStoreAdminUser_1(hashMap);
    }
}


