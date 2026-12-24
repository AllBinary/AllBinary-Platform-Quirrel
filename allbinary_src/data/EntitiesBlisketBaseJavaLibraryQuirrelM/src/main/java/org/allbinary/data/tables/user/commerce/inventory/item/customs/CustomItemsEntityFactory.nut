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
// package org.allbinary.data.tables.user.commerce.inventory.item.customs

::CustomItemsEntityFactory <- class(::JObject) {
    static jclassname = "CustomItemsEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item.customs";
    static jinterfaces = " ";
    static jclinitstate = [0, "CustomItemsEntityFactory"];
    logUtil = null;

    function initFields_CustomItemsEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::CustomItemsEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::CustomItemsEntityFactory);
            if (!("CustomItemsEntityFactory.instance" in ::jstatic)) {
                ::jstatic["CustomItemsEntityFactory.instance"] <- null;
                ::jstatic["CustomItemsEntityFactory.instance"] <- ::CustomItemsEntityFactory().jinit_CustomItemsEntityFactory_0();
            }
        }
        return ::jstatic["CustomItemsEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::CustomItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::CustomItemsEntityFactory);
        ::jstatic["CustomItemsEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CustomItemsEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CustomItemsEntityFactory.staticGet_instance();
    }
    

    function jinit_CustomItemsEntityFactory_0() {
        if (::CustomItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::CustomItemsEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomItemsEntityFactory();
        return this;
    }
    

    function getCustomItemsEntityInstance_0() {
        try {
            return ::CustomItemsEntity().jinit_CustomItemsEntity_0();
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


