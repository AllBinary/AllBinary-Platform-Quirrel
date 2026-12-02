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

::NewUserFactory <- class(::JObject) {
    static jclassname = "NewUserFactory";
    static jpackage = "org.allbinary.business.user";
    static jinterfaces = " ";

    function initFields_NewUserFactory() {
    }
    

    function jinit_NewUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NewUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::User().jinit_User_0();
    }
    

    function getInstance_1(transformInfoInterface) {
        local httpTransformInfoInterface = transformInfoInterface;
        local httpServletRequest = httpTransformInfoInterface.getPageContext_0().getRequest_0();
        local hashMap = ::RequestParams().jinit_RequestParams_1(httpServletRequest).toHashMap_0();
        local role = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"));
        hashMap.put_2(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"), role);
        return ::CreateUserFactory.getInstance_1(hashMap);
    }
    

    function getInstance_2(httpServletRequest, propertiesHashMap) {
        if ((propertiesHashMap != null)) {
            local requestHashMap = ::RequestParams().jinit_RequestParams_1(httpServletRequest).toHashMap_0();
            local roleString = propertiesHashMap.get_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"));
            requestHashMap.put_2(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"), roleString);
            return ::CreateUserFactory.getInstance_1(requestHashMap);
        } else {
            throw ::Exception().jinit_Exception_1("Null HashMap");
        }
    }
}


