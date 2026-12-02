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
// package org.allbinary.data.tables.advertisement.areas

::AdvertisementAreasEntityFactory <- class(::JObject) {
    static jclassname = "AdvertisementAreasEntityFactory";
    static jpackage = "org.allbinary.data.tables.advertisement.areas";
    static jinterfaces = " ";

    function initFields_AdvertisementAreasEntityFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("AdvertisementAreasEntityFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["AdvertisementAreasEntityFactory.CLASSNAME"] <- null;
            ::jstatic["AdvertisementAreasEntityFactory.CLASSNAME"] <- "org.allbinary.data.tables.AdvertisementEntity";
        }
        return ::jstatic["AdvertisementAreasEntityFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["AdvertisementAreasEntityFactory.CLASSNAME"] <- value;
        return value;
    };
    

    function jinit_AdvertisementAreasEntityFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementAreasEntityFactory();
        return this;
    }
    

    function getInstance_0() {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            return ::AdvertisementAreasEntity().jinit_AdvertisementAreasEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, "AdvertisementAreasEntityFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


