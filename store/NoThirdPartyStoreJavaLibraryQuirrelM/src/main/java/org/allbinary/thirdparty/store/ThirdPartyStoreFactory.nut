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
// package org.allbinary.thirdparty.store

::ThirdPartyStoreFactory <- class(::JObject) {
    static jclassname = "ThirdPartyStoreFactory";
    static jpackage = "org.allbinary.thirdparty.store";
    static jinterfaces = " ";

    function initFields_ThirdPartyStoreFactory() {
    }
    function staticGet_instance() {
        if (!("ThirdPartyStoreFactory.instance" in ::jstatic)) {
            ::jstatic["ThirdPartyStoreFactory.instance"] <- null;
            ::jstatic["ThirdPartyStoreFactory.instance"] <- ::NoThirdPartyStore().jinit_NoThirdPartyStore_0();
        }
        return ::jstatic["ThirdPartyStoreFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ThirdPartyStoreFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ThirdPartyStoreFactory.staticGet_instance();
    }
    

    function jinit_ThirdPartyStoreFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThirdPartyStoreFactory();
        return this;
    }
}


