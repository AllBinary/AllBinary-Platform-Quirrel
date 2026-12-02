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
// package org.allbinary.business.user.modules.admin

::AdminUser <- class(::User) {
    static jclassname = "AdminUser";
    static jpackage = "org.allbinary.business.user.modules.admin";
    static jinterfaces = " ";

    function initFields_AdminUser() {
    }
    

    function jinit_AdminUser_0() {
        ::User.jinit_User_0.call(this);
        this.initFields_AdminUser();
        return this;
    }
    

    function jinit_AdminUser_1(userHashMap) {
        ::User.jinit_User_1.call(this, userHashMap);
        this.initFields_AdminUser();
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


