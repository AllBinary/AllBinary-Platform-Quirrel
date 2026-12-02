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

::AdvertisementCampaign <- class(::JObject) {
    static jclassname = "AdvertisementCampaign";
    static jpackage = "org.allbinary.business.advertisement.campaign";
    static jinterfaces = " AdvertisementCampaignInterface ";
    hashMap = null;

    function initFields_AdvertisementCampaign() {
        ;
    }
    

    function jinit_AdvertisementCampaign_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementCampaign();
        this.hashMap = hashMap;
        return this;
    }
    

    function getComponent_0() {
        return null;
    }
    

    function getName_0() {
        return this.hashMap.get_1(::AdvertisementCampaignData.getInstance_0().NAME);
    }
    

    function setComponentName_1(name) {
        this.hashMap.put_2(::DynamicObjectData.staticGet_NAME(), name);
    }
    

    function setName_1(name) {
        this.hashMap.put_2(::AdvertisementCampaignData.getInstance_0().NAME, name);
    }
    

    function search_1(advertisementSearchInterface) {
        return null;
    }
}


