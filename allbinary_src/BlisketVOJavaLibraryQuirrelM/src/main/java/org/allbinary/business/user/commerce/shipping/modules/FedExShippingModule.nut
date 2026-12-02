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
// package org.allbinary.business.user.commerce.shipping.modules

::FedExShippingModule <- class(::JObject) {
    static jclassname = "FedExShippingModule";
    static jpackage = "org.allbinary.business.user.commerce.shipping.modules";
    static jinterfaces = " ShippingInterface ";
    name = null;
    description = null;

    function initFields_FedExShippingModule() {
        this.name = "FedEx";
        this.description = "Fast Mail";
    }
    

    function jinit_FedExShippingModule_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FedExShippingModule();
        return this;
    }
    

    function getCost_1(order) {
        return ::Money().jinit_Money_0();
    }
    

    function getDescription_0() {
        return this.description;
    }
    

    function getName_0() {
        return this.name;
    }
}


