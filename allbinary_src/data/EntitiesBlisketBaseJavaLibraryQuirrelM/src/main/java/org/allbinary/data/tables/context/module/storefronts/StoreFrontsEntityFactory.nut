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
// package org.allbinary.data.tables.context.module.storefronts

::StoreFrontsEntityFactory <- class(::JObject) {
    static jclassname = "StoreFrontsEntityFactory";
    static jpackage = "org.allbinary.data.tables.context.module.storefronts";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreFrontsEntityFactory"];
    logUtil = null;

    function initFields_StoreFrontsEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::StoreFrontsEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::StoreFrontsEntityFactory);
            if (!("StoreFrontsEntityFactory.instance" in ::jstatic)) {
                ::jstatic["StoreFrontsEntityFactory.instance"] <- null;
                ::jstatic["StoreFrontsEntityFactory.instance"] <- ::StoreFrontsEntityFactory().jinit_StoreFrontsEntityFactory_0();
            }
        }
        return ::jstatic["StoreFrontsEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreFrontsEntityFactory.jclinitstate[0] != 3) ::jclinit(::StoreFrontsEntityFactory);
        ::jstatic["StoreFrontsEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFrontsEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreFrontsEntityFactory.staticGet_instance();
    }
    

    function jinit_StoreFrontsEntityFactory_0() {
        if (::StoreFrontsEntityFactory.jclinitstate[0] != 3) ::jclinit(::StoreFrontsEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontsEntityFactory();
        return this;
    }
    

    function getStoreFrontsEntityInstance_0() {
        try {
            return ::StoreFrontsEntity().jinit_StoreFrontsEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


