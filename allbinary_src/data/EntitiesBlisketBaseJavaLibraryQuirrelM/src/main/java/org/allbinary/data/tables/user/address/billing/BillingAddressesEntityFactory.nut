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
// package org.allbinary.data.tables.user.address.billing

::BillingAddressesEntityFactory <- class(::JObject) {
    static jclassname = "BillingAddressesEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.address.billing";
    static jinterfaces = " ";
    static jclinitstate = [0, "BillingAddressesEntityFactory"];
    logUtil = null;

    function initFields_BillingAddressesEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::BillingAddressesEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::BillingAddressesEntityFactory);
            if (!("BillingAddressesEntityFactory.instance" in ::jstatic)) {
                ::jstatic["BillingAddressesEntityFactory.instance"] <- null;
                ::jstatic["BillingAddressesEntityFactory.instance"] <- ::BillingAddressesEntityFactory().jinit_BillingAddressesEntityFactory_0();
            }
        }
        return ::jstatic["BillingAddressesEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BillingAddressesEntityFactory.jclinitstate[0] != 3) ::jclinit(::BillingAddressesEntityFactory);
        ::jstatic["BillingAddressesEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BillingAddressesEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BillingAddressesEntityFactory.staticGet_instance();
    }
    

    function jinit_BillingAddressesEntityFactory_0() {
        if (::BillingAddressesEntityFactory.jclinitstate[0] != 3) ::jclinit(::BillingAddressesEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BillingAddressesEntityFactory();
        return this;
    }
    

    function getInstance_1(userName) {
        try {
            return ::BillingAddressesEntity().jinit_BillingAddressesEntity_1(userName);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


