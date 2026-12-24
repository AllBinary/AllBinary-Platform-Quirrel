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

::XmlOptionItemsEntityFactory <- class(::JObject) {
    static jclassname = "XmlOptionItemsEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item.options";
    static jinterfaces = " ";
    static jclinitstate = [0, "XmlOptionItemsEntityFactory"];
    logUtil = null;

    function initFields_XmlOptionItemsEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::XmlOptionItemsEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::XmlOptionItemsEntityFactory);
            if (!("XmlOptionItemsEntityFactory.instance" in ::jstatic)) {
                ::jstatic["XmlOptionItemsEntityFactory.instance"] <- null;
                ::jstatic["XmlOptionItemsEntityFactory.instance"] <- ::XmlOptionItemsEntityFactory().jinit_XmlOptionItemsEntityFactory_0();
            }
        }
        return ::jstatic["XmlOptionItemsEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::XmlOptionItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::XmlOptionItemsEntityFactory);
        ::jstatic["XmlOptionItemsEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::XmlOptionItemsEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::XmlOptionItemsEntityFactory.staticGet_instance();
    }
    

    function jinit_XmlOptionItemsEntityFactory_0() {
        if (::XmlOptionItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::XmlOptionItemsEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XmlOptionItemsEntityFactory();
        return this;
    }
    

    function getXmlOptionItemsEntityInstance_0() {
        try {
            return ::XmlOptionItemsEntity().jinit_XmlOptionItemsEntity_0();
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


