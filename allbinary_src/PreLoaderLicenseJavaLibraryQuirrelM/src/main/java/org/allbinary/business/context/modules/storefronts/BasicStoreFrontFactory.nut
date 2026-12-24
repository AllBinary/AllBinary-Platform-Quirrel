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
// package org.allbinary.business.context.modules.storefronts

::BasicStoreFrontFactory <- class(::JObject) {
    static jclassname = "BasicStoreFrontFactory";
    static jpackage = "org.allbinary.business.context.modules.storefronts";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicStoreFrontFactory"];
    logUtil = null;

    function initFields_BasicStoreFrontFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::BasicStoreFrontFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicStoreFrontFactory);
            if (!("BasicStoreFrontFactory.instance" in ::jstatic)) {
                ::jstatic["BasicStoreFrontFactory.instance"] <- null;
                ::jstatic["BasicStoreFrontFactory.instance"] <- ::BasicStoreFrontFactory().jinit_BasicStoreFrontFactory_0();
            }
        }
        return ::jstatic["BasicStoreFrontFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicStoreFrontFactory.jclinitstate[0] != 3) ::jclinit(::BasicStoreFrontFactory);
        ::jstatic["BasicStoreFrontFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicStoreFrontFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicStoreFrontFactory.staticGet_instance();
    }
    

    function jinit_BasicStoreFrontFactory_0() {
        if (::BasicStoreFrontFactory.jclinitstate[0] != 3) ::jclinit(::BasicStoreFrontFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicStoreFrontFactory();
        return this;
    }
    

    function getInstance_1(storeName) {
        try {
            local storeFronts = ::BasicStoreFrontsEntity().jinit_BasicStoreFrontsEntity_0();
            return storeFronts.getStoreFrontInterface_1(storeName);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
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


