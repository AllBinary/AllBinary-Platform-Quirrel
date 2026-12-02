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
// package org.allbinary.business.advertisement.area

::AdvertisementArea <- class(::JObject) {
    static jclassname = "AdvertisementArea";
    static jpackage = "org.allbinary.business.advertisement.area";
    static jinterfaces = " AdvertisementAreaInterface ";
    name = null;
    storeName = null;
    description = null;
    advertisementAreaConstraintsInterface = null;
    campaign = null;

    function initFields_AdvertisementArea() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_AdvertisementArea_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementArea();
        this.name = hashMap.get_1(::AdvertisementAreaData.getInstance_0().NAME);
        this.storeName = hashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        this.description = hashMap.get_1(::AdvertisementAreaData.getInstance_0().DESCRIPTION);
        local constraintsDomString = hashMap.get_1(::AdvertisementAreaData.getInstance_0().CONSTRAINTS);
        local document = ::DomDocumentHelper.create_1(constraintsDomString);
        this.advertisementAreaConstraintsInterface = ::AdvertisementAreaConstraints().jinit_AdvertisementAreaConstraints_1(document);
        this.campaign = hashMap.get_1(::AdvertisementCampaignData.getInstance_0().NAME);
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getStoreName_0() {
        return this.storeName;
    }
    

    function getDescription_0() {
        return this.description;
    }
    

    function getConstraints_0() {
        return this.advertisementAreaConstraintsInterface;
    }
    

    function getCampaign_0() {
        return this.campaign;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function setStoreName_1(storeName) {
        this.storeName = storeName;
    }
    

    function setDescription_1(description) {
        this.description = description;
    }
    

    function setConstraints_1(advertisementConstraintsInterface) {
        this.advertisementAreaConstraintsInterface = this.advertisementAreaConstraintsInterface;
    }
    

    function setCampaign_1(campaign) {
        this.campaign = campaign;
    }
}


