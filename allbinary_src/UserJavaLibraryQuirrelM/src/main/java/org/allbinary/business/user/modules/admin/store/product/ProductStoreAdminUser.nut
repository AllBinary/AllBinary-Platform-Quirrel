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

::ProductStoreAdminUser <- class(::User) {
    static jclassname = "ProductStoreAdminUser";
    static jpackage = "org.allbinary.business.user.modules.admin.store.product";
    static jinterfaces = " ";

    function initFields_ProductStoreAdminUser() {
    }
    

    function jinit_ProductStoreAdminUser_0() {
        ::User.jinit_User_0.call(this);
        this.initFields_ProductStoreAdminUser();
        return this;
    }
    

    function jinit_ProductStoreAdminUser_1(userHashMap) {
        ::User.jinit_User_1.call(this, userHashMap);
        this.initFields_ProductStoreAdminUser();
        return this;
    }
    

    function validateSession_1(weblisketSession) {
        ::User.validateSession_1.call(this, weblisketSession);
        this.updateSession_1(weblisketSession);
    }
    

    function updateSession_1(weblisketSession) {
        weblisketSession.setStoreName_1(this.getPermissions_0());
    }
}


