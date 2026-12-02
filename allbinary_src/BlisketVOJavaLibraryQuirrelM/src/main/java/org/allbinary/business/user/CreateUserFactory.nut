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
// package org.allbinary.business.user

::CreateUserFactory <- class(::JObject) {
    static jclassname = "CreateUserFactory";
    static jpackage = "org.allbinary.business.user";
    static jinterfaces = " ";

    function initFields_CreateUserFactory() {
    }
    

    function jinit_CreateUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CreateUserFactory();
        return this;
    }
    

    function getInstance_1(hashMap) {
        if ((hashMap != null)) {
            local roleString = hashMap.get_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"));
            if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", roleString)) {
                local role = ::UserRoleB.getRole_1(roleString);
                return role.getUserFactory_0().getInstance_1(hashMap);
            } else {
                throw ::Exception().jinit_Exception_1("No Role Specified");
            }
        } else {
            throw ::Exception().jinit_Exception_1("Null HashMap");
        }
    }
}


