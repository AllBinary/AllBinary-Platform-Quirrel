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
// package org.allbinary.data.tables.user.commerce.inventory.item.downloads

::DownloadItemsEntityFactory <- class(::JObject) {
    static jclassname = "DownloadItemsEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item.downloads";
    static jinterfaces = " ";
    static jclinitstate = [0, "DownloadItemsEntityFactory"];
    logUtil = null;

    function initFields_DownloadItemsEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::DownloadItemsEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::DownloadItemsEntityFactory);
            if (!("DownloadItemsEntityFactory.instance" in ::jstatic)) {
                ::jstatic["DownloadItemsEntityFactory.instance"] <- null;
                ::jstatic["DownloadItemsEntityFactory.instance"] <- ::DownloadItemsEntityFactory().jinit_DownloadItemsEntityFactory_0();
            }
        }
        return ::jstatic["DownloadItemsEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::DownloadItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::DownloadItemsEntityFactory);
        ::jstatic["DownloadItemsEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DownloadItemsEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DownloadItemsEntityFactory.staticGet_instance();
    }
    

    function jinit_DownloadItemsEntityFactory_0() {
        if (::DownloadItemsEntityFactory.jclinitstate[0] != 3) ::jclinit(::DownloadItemsEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DownloadItemsEntityFactory();
        return this;
    }
    

    function getDownloadItemsEntityInstance_0() {
        try {
            return ::DownloadItemsEntity().jinit_DownloadItemsEntity_0();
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


