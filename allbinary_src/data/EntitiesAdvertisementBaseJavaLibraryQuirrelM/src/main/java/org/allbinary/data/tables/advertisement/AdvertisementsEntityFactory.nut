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
// package org.allbinary.data.tables.advertisement

::AdvertisementsEntityFactory <- class(::JObject) {
    static jclassname = "AdvertisementsEntityFactory";
    static jpackage = "org.allbinary.data.tables.advertisement";
    static jinterfaces = " ";

    function initFields_AdvertisementsEntityFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("AdvertisementsEntityFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["AdvertisementsEntityFactory.CLASSNAME"] <- null;
            ::jstatic["AdvertisementsEntityFactory.CLASSNAME"] <- "org.allbinary.data.tables.AdvertisementEntity";
        }
        return ::jstatic["AdvertisementsEntityFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["AdvertisementsEntityFactory.CLASSNAME"] <- value;
        return value;
    };
    

    function jinit_AdvertisementsEntityFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementsEntityFactory();
        return this;
    }
    

    function getInstance_0() {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            return ::AdvertisementsEntity().jinit_AdvertisementsEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, "AdvertisementEntityFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


