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
// package org.allbinary.business.user.modules

::UserFactory <- class(::JObject) {
    static jclassname = "UserFactory";
    static jpackage = "org.allbinary.business.user.modules";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_UserFactory() {
    }
    

    function jinit_UserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserFactory();
        return this;
    }
    

    function getInstance_1(hashMap) {
        return ::User().jinit_User_1(hashMap);
    }
}


