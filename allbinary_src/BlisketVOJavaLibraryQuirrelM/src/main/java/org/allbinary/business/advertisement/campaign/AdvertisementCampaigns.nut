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

::AdvertisementCampaigns <- class(::JObject) {
    static jclassname = "AdvertisementCampaigns";
    static jpackage = "org.allbinary.business.advertisement.campaign";
    static jinterfaces = " AdvertisementCampaignsInterface ";
    advertisementsVector = null;

    function initFields_AdvertisementCampaigns() {
        ;
    }
    

    function jinit_AdvertisementCampaigns_1(vector) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementCampaigns();
        this.advertisementsVector = this.advertisementsVector;
        return this;
    }
    

    function add_1(advertisementInterface) {
        this.advertisementsVector.add_1(advertisementInterface);
    }
    

    function get_1(index) {
        return this.advertisementsVector.get_1(index);
    }
    

    function size_0() {
        return this.advertisementsVector.size_0();
    }
    

    function isEnabled_0() {
        return true;
    }
    

    function search_1(advertisementSearchInterface) {
        return null;
    }
}


