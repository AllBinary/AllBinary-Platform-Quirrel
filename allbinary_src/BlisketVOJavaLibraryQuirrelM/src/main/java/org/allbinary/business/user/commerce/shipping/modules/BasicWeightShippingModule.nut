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

::BasicWeightShippingModule <- class(::JObject) {
    static jclassname = "BasicWeightShippingModule";
    static jpackage = "org.allbinary.business.user.commerce.shipping.modules";
    static jinterfaces = " ShippingInterface ";
    commonStrings = null;
    name = null;
    description = null;

    function initFields_BasicWeightShippingModule() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.name = "Basic Shipping (5 to 7 working days)";
        this.description = "We will soon provide a variety of shipping methods.";
    }
    

    function jinit_BasicWeightShippingModule_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWeightShippingModule();
        return this;
    }
    

    function getCost_1(order) {
        local basket = order.getBasket_0();
        local money = ::Money().jinit_Money_0();
        money.add_1(basket.getTotalWeight_0());
        money.multiply_1(1);
        money.add_1("3.50");
        return money;
    }
    

    function getDescription_0() {
        return this.description;
    }
    

    function getName_0() {
        return this.name;
    }
}


