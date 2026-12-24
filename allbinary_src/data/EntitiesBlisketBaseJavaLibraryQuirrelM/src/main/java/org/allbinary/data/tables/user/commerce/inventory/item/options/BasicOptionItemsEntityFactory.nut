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
// package org.allbinary.data.tables.user.commerce.inventory.item.options

::BasicOptionItemsEntityFactory <- class(::JObject) {
    static jclassname = "BasicOptionItemsEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item.options";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicOptionItemsEntityFactory"];
    logUtil = null;

    function initFields_BasicOptionItemsEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::BasicOptionItemsEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicOptionItemsEntityFactory);
            if (!("BasicOptionItemsEntityFactory.instance" in ::jstatic)) {
                ::jstatic["BasicOptionItemsEntityFactory.instance"] <- null;
                ::jstatic["BasicOptionItemsEntityFactory.instance"] <- ::BasicOptionItemsEntityFactory().jinit_BasicOptionItemsEntityFactory_0();
            }
        }
        return ::jstatic["BasicOptionItemsEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicOptionItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::BasicOptionItemsEntityFactory);
        ::jstatic["BasicOptionItemsEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicOptionItemsEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicOptionItemsEntityFactory.staticGet_instance();
    }
    

    function jinit_BasicOptionItemsEntityFactory_0() {
        if (::BasicOptionItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::BasicOptionItemsEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicOptionItemsEntityFactory();
        return this;
    }
    

    function getBasicOptionItemsEntityInstance_0() {
        try {
            return ::BasicOptionItemsEntity().jinit_BasicOptionItemsEntity_0();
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


