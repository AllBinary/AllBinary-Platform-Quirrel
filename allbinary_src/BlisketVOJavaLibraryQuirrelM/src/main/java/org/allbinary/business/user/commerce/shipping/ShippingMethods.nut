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
// package org.allbinary.business.user.commerce.shipping

::ShippingMethods <- class(::JObject) {
    static jclassname = "ShippingMethods";
    static jpackage = "org.allbinary.business.user.commerce.shipping";
    static jinterfaces = " ShippingMethodsInterface ";
    logUtil = null;
    commonStrings = null;
    shippingVector = null;
    defaultShippingMethodInterface = null;

    function initFields_ShippingMethods() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_ShippingMethods_2(abeClientInformation, storeFrontInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingMethods();
        this.defaultShippingMethodInterface = ::ShippingMethodsFactory().jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface).getDefaultInstance_0();
        this.shippingVector = ::ShippingMethodsFactory().jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface).getInstance_0();
        return this;
    }
    

    function get_0() {
        return this.shippingVector;
    }
    

    function getShippingInterface_1(name) {
        local shipping = null;
        local size = this.shippingVector.size_0();
        for (local index = 0; (index < size); index++) {
            shipping = this.shippingVector.get_1(index);
            if ((::jcall(name, "compareTo_1", ::jcall(shipping, "getName_0")) == 0)) {
                return shipping;
            }
        }
        local error_ = ("Error Finding Shipping: " + name);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SHIPPINGERROR)) {
            this.logUtil.putF_3(this.commonStrings.EXCEPTION, this, "getShippingInterface(String name)");
        }
        throw ::Exception().jinit_Exception_1(error_);
    }
    

    function getDefault_0() {
        return this.defaultShippingMethodInterface;
    }
}


