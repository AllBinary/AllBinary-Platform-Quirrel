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
// package org.allbinary.business.user.role

::UserRole <- class(::JObject) {
    static jclassname = "UserRole";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " Serializable ";
    basicUserRole = null;
    userFactoryInterface = null;

    function initFields_UserRole() {
        ;
        ;
    }
    

    function jinit_UserRole_2(aBasicUserRole, aUserFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserRole();
        this.basicUserRole = aBasicUserRole;
        this.userFactoryInterface = aUserFactoryInterface;
        return this;
    }
    

    function toString_0() {
        return ::jcall(this.basicUserRole, "toString_0");
    }
    

    function getBasicUserRole_0() {
        return this.basicUserRole;
    }
    

    function getUserFactory_0() {
        return this.userFactoryInterface;
    }
    

    function getSessionTimeout_0() {
        return this.basicUserRole.getSessionTimeout_0();
    }
    

    function getSessionInactivityTimeout_0() {
        return this.basicUserRole.getSessionInactivityTimeout_0();
    }
}


