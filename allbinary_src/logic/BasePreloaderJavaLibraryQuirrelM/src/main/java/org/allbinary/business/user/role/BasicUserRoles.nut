/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

::BasicUserRoles <- class(::JObject) {
    static jclassname = "BasicUserRoles";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicUserRoles"];
    roleVector = null;

    function initFields_BasicUserRoles() {
        this.roleVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_BasicUserRoles_0() {
        if (::BasicUserRoles.jclinitstate[0] != 3) ::jclinit(::BasicUserRoles);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicUserRoles();
        return this;
    }
    function staticGet_instance() {
        if (::BasicUserRoles.jclinitstate[0] != 3) {
            ::jclinit(::BasicUserRoles);
            if (!("BasicUserRoles.instance" in ::jstatic)) {
                ::jstatic["BasicUserRoles.instance"] <- null;
                ::jstatic["BasicUserRoles.instance"] <- ::BasicUserRoles().jinit_BasicUserRoles_0();
            }
        }
        return ::jstatic["BasicUserRoles.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicUserRoles.jclinitstate[0] != 3) ::jclinit(::BasicUserRoles);
        ::jstatic["BasicUserRoles.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicUserRoles, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicUserRoles.staticGet_instance();
    }
    

    function getRole_1(role) {
        local roleVector = this.getAll_0();
        local size = roleVector.size_0();
        for (local index = 0; (index < size); index++) {
            local userRole = roleVector.get_1(index);
            if ((::jcall(role, "compareTo_1", ::jcall(userRole, "toString_0")) == 0)) {
                return userRole;
            }
        }
        throw ::Exception().jinit_Exception_1("Unable to get role - Unknown Role");
    }
    

    function getAll_0() {
        return this.roleVector;
    }
}


