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
// package org.allbinary.data.tables.advertisement.campaign.internal

::AdvertisementCampaignInternalEntityFactory <- class(::JObject) {
    static jclassname = "AdvertisementCampaignInternalEntityFactory";
    static jpackage = "org.allbinary.data.tables.advertisement.campaign.internal";
    static jinterfaces = " ";

    function initFields_AdvertisementCampaignInternalEntityFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("AdvertisementCampaignInternalEntityFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["AdvertisementCampaignInternalEntityFactory.CLASSNAME"] <- null;
            ::jstatic["AdvertisementCampaignInternalEntityFactory.CLASSNAME"] <- "org.allbinary.data.tables.AdvertisementCampaignEntity";
        }
        return ::jstatic["AdvertisementCampaignInternalEntityFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["AdvertisementCampaignInternalEntityFactory.CLASSNAME"] <- value;
        return value;
    };
    

    function jinit_AdvertisementCampaignInternalEntityFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementCampaignInternalEntityFactory();
        return this;
    }
    

    function getInstance_0() {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            return ::AdvertisementCampaignInternalEntity().jinit_AdvertisementCampaignInternalEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, "AdvertisementCampaignEntityFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


