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
// package org.allbinary.business.user.modules.customer.wholesale

::WholesaleUserFactory <- class(::JObject) {
    static jclassname = "WholesaleUserFactory";
    static jpackage = "org.allbinary.business.user.modules.customer.wholesale";
    static jinterfaces = " UserFactoryInterface ";

    function initFields_WholesaleUserFactory() {
    }
    

    function jinit_WholesaleUserFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WholesaleUserFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::WholesaleUser().jinit_WholesaleUser_0();
    }
    

    function getInstance_1(hashMap) {
        return ::WholesaleUser().jinit_WholesaleUser_1(hashMap);
    }
}


