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
// package org.allbinary.data.tables.user.commerce.inventory.item.permissions

::PermissionItemsEntityFactory <- class(::JObject) {
    static jclassname = "PermissionItemsEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item.permissions";
    static jinterfaces = " ";
    static jclinitstate = [0, "PermissionItemsEntityFactory"];
    logUtil = null;

    function initFields_PermissionItemsEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::PermissionItemsEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::PermissionItemsEntityFactory);
            if (!("PermissionItemsEntityFactory.instance" in ::jstatic)) {
                ::jstatic["PermissionItemsEntityFactory.instance"] <- null;
                ::jstatic["PermissionItemsEntityFactory.instance"] <- ::PermissionItemsEntityFactory().jinit_PermissionItemsEntityFactory_0();
            }
        }
        return ::jstatic["PermissionItemsEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PermissionItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::PermissionItemsEntityFactory);
        ::jstatic["PermissionItemsEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PermissionItemsEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PermissionItemsEntityFactory.staticGet_instance();
    }
    

    function jinit_PermissionItemsEntityFactory_0() {
        if (::PermissionItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::PermissionItemsEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PermissionItemsEntityFactory();
        return this;
    }
    

    function getPermissionItemsEntityInstance_0() {
        if (::PermissionItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::PermissionItemsEntityFactory);
        local logUtil = ::LogUtil.getInstance_0();
        try {
            return ::PermissionItemsEntity().jinit_PermissionItemsEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                logUtil.put_4(commonStrings.EXCEPTION, "PermissionItemsEntityFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


