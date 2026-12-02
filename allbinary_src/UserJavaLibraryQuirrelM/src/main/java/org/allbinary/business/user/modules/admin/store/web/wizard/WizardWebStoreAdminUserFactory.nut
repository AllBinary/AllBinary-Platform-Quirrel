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
// package org.allbinary.business.user.modules.admin.store.web.wizard

::WizardWebStoreAdminUserFactory <- class(::JObject) {
    static jclassname = "WizardWebStoreAdminUserFactory";
    static jpackage = "org.allbinary.business.user.modules.admin.store.web.wizard";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_WizardWebStoreAdminUserFactory() {
    }
    

    function jinit_WizardWebStoreAdminUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WizardWebStoreAdminUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::WizardWebStoreAdminUser().jinit_WizardWebStoreAdminUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::WizardWebStoreAdminUser().jinit_WizardWebStoreAdminUser_1(hashMap);
    }
}


