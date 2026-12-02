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
// package org.allbinary.business.user.modules.customer.affiliate

::AffiliateUserFactory <- class(::JObject) {
    static jclassname = "AffiliateUserFactory";
    static jpackage = "org.allbinary.business.user.modules.customer.affiliate";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_AffiliateUserFactory() {
    }
    

    function jinit_AffiliateUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AffiliateUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::AffiliateUser().jinit_AffiliateUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::AffiliateUser().jinit_AffiliateUser_1(hashMap);
    }
}


