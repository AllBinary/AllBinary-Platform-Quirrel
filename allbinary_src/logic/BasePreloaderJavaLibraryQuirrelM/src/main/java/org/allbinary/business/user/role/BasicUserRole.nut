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

::BasicUserRole <- class(::JObject) {
    static jclassname = "BasicUserRole";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " Serializable ";
    m_int_RoleId = 0;
    role = null;
    displayValue = null;
    sessionTimeout = 0;
    sessionInactivityTimeout = 0;

    function initFields_BasicUserRole() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_BasicUserRole_4(aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout) {
        this.jinit_BasicUserRole_5(aRole, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout);
        return this;
    }
    

    function jinit_BasicUserRole_5(aRole, aDisplayValue, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicUserRole();
        this.m_int_RoleId = a_int_RoleId;
        this.role = aRole;
        this.displayValue = aDisplayValue;
        this.sessionTimeout = aSessionTimeout;
        this.sessionInactivityTimeout = aSessionInactivityTimeout;
        ::BasicUserRoles.getInstance_0().roleVector.add_1(this);
        return this;
    }
    

    function getRoleId_0() {
        return this.m_int_RoleId;
    }
    

    function getRole_0() {
        return this.role;
    }
    

    function getSessionTimeout_0() {
        return this.sessionTimeout;
    }
    

    function getSessionInactivityTimeout_0() {
        return this.sessionInactivityTimeout;
    }
    

    function equals_1(basicUserRole) {
        if ((this.getRoleId_0() == basicUserRole.getRoleId_0())) {
            return true;
        }
        return false;
    }
    

    function toString_0() {
        return this.getRole_0();
    }
}


