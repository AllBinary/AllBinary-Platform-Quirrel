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

::UserRoleB <- class(::UserRole) {
    static jclassname = "UserRoleB";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";

    function initFields_UserRoleB() {
    }
    function staticGet_roleVector() {
        if (!("UserRoleB.roleVector" in ::jstatic)) {
            ::jstatic["UserRoleB.roleVector"] <- null;
            ::jstatic["UserRoleB.roleVector"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
        }
        return ::jstatic["UserRoleB.roleVector"];
    }
    function staticSet_roleVector(value) {
        ::jstatic["UserRoleB.roleVector"] <- value;
        return value;
    };
    

    function jinit_UserRoleB_2(aBasicUserRole, aUserFactoryInterface) {
        ::UserRole.jinit_UserRole_2.call(this, aBasicUserRole, aUserFactoryInterface);
        this.initFields_UserRoleB();
        ::UserRoleB.staticGet_roleVector().add_1(this);
        return this;
    }
    

    function getRole_1(role) {
        ::UserRoleFactory.getInstance_0();
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", role)) {
            local roleVector = ::UserRoleB.getAll_0();
            local size = roleVector.size_0();
            for (local index = 0; (index < size); index++) {
                local userRole = roleVector.get_1(index);
                if ((::jcall(role, "compareTo_1", ::jcall(userRole, "toString_0")) == 0)) {
                    return userRole;
                }
            }
        }
        throw ::Exception().jinit_Exception_1(("Unable to get role - Unknown Role = " + role));
    }
    

    function getAll_0() {
        ::UserRoleFactory.getInstance_0();
        return ::UserRoleB.staticGet_roleVector();
    }
}


