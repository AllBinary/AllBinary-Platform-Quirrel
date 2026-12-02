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

::NoShippingModule <- class(::JObject) {
    static jclassname = "NoShippingModule";
    static jpackage = "org.allbinary.business.user.commerce.shipping.modules";
    static jinterfaces = " ShippingInterface ";
    commonStrings = null;
    name = null;
    description = null;

    function initFields_NoShippingModule() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.name = "No Shipping";
        this.description = "This shipping method is for items that are not shipped.";
    }
    

    function jinit_NoShippingModule_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoShippingModule();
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


