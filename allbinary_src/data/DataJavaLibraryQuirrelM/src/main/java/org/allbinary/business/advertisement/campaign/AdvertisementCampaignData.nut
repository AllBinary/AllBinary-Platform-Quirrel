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
// package org.allbinary.business.advertisement.campaign

::AdvertisementCampaignData <- class(::JObject) {
    static jclassname = "AdvertisementCampaignData";
    static jpackage = "org.allbinary.business.advertisement.campaign";
    static jinterfaces = " ";
    static jclinitstate = [0, "AdvertisementCampaignData"];
    NAME = null;
    DESCRIPTION = null;
    CONFIG = null;

    function initFields_AdvertisementCampaignData() {
        this.NAME = "ADVERTISEMENTCAMPAIGN_NAME";
        this.DESCRIPTION = "ADVERTISEMENTCAMPAIGN_DESCRIPTION";
        this.CONFIG = "ADVERTISEMENTCAMPAIGN_CONFIG";
    }
    function staticGet_instance() {
        if (::AdvertisementCampaignData.jclinitstate[0] != 3) {
            ::jclinit(::AdvertisementCampaignData);
            if (!("AdvertisementCampaignData.instance" in ::jstatic)) {
                ::jstatic["AdvertisementCampaignData.instance"] <- null;
                ::jstatic["AdvertisementCampaignData.instance"] <- ::AdvertisementCampaignData().jinit_AdvertisementCampaignData_0();
            }
        }
        return ::jstatic["AdvertisementCampaignData.instance"];
    }
    function staticSet_instance(value) {
        if (::AdvertisementCampaignData.jclinitstate[0] != 3) ::jclinit(::AdvertisementCampaignData);
        ::jstatic["AdvertisementCampaignData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AdvertisementCampaignData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AdvertisementCampaignData.staticGet_instance();
    }
    

    function jinit_AdvertisementCampaignData_0() {
        if (::AdvertisementCampaignData.jclinitstate[0] != 3) ::jclinit(::AdvertisementCampaignData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementCampaignData();
        return this;
    }
}


