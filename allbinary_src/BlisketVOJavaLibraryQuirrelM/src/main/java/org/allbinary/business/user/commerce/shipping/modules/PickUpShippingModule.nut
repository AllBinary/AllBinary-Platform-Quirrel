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

::PickUpShippingModule <- class(::JObject) {
    static jclassname = "PickUpShippingModule";
    static jpackage = "org.allbinary.business.user.commerce.shipping.modules";
    static jinterfaces = " ShippingInterface ";
    commonStrings = null;
    name = null;
    description = null;

    function initFields_PickUpShippingModule() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.name = "No Shipping (For Pickup Orders Only)";
        this.description = "This shipping method is for pickup orders only.";
    }
    

    function jinit_PickUpShippingModule_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PickUpShippingModule();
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


