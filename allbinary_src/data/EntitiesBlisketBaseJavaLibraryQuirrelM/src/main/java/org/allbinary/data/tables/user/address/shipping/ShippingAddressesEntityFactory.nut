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
// package org.allbinary.data.tables.user.address.shipping

::ShippingAddressesEntityFactory <- class(::JObject) {
    static jclassname = "ShippingAddressesEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.address.shipping";
    static jinterfaces = " ";
    static jclinitstate = [0, "ShippingAddressesEntityFactory"];
    logUtil = null;

    function initFields_ShippingAddressesEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::ShippingAddressesEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::ShippingAddressesEntityFactory);
            if (!("ShippingAddressesEntityFactory.instance" in ::jstatic)) {
                ::jstatic["ShippingAddressesEntityFactory.instance"] <- null;
                ::jstatic["ShippingAddressesEntityFactory.instance"] <- ::ShippingAddressesEntityFactory().jinit_ShippingAddressesEntityFactory_0();
            }
        }
        return ::jstatic["ShippingAddressesEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ShippingAddressesEntityFactory.jclinitstate[0] != 3) ::jclinit(::ShippingAddressesEntityFactory);
        ::jstatic["ShippingAddressesEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ShippingAddressesEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ShippingAddressesEntityFactory.staticGet_instance();
    }
    

    function jinit_ShippingAddressesEntityFactory_0() {
        if (::ShippingAddressesEntityFactory.jclinitstate[0] != 3) ::jclinit(::ShippingAddressesEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingAddressesEntityFactory();
        return this;
    }
    

    function getInstance_1(userName) {
        try {
            return ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(userName);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getShippingAddressesEntityInstance()", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


