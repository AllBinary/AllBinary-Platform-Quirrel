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
// package org.allbinary.business.user.modules.customer.subscriber

::SubscriberUserFactory <- class(::JObject) {
    static jclassname = "SubscriberUserFactory";
    static jpackage = "org.allbinary.business.user.modules.customer.subscriber";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_SubscriberUserFactory() {
    }
    

    function jinit_SubscriberUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SubscriberUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::SubscriberUser().jinit_SubscriberUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::SubscriberUser().jinit_SubscriberUser_1(hashMap);
    }
}


