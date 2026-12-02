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
// package org.allbinary.business.advertisement.search

::AdvertisementSearchData <- class(::JObject) {
    static jclassname = "AdvertisementSearchData";
    static jpackage = "org.allbinary.business.advertisement.search";
    static jinterfaces = " ";
    TITLE = null;
    PRICE = null;
    RELEVANCY = null;
    POPULARITY = null;

    function initFields_AdvertisementSearchData() {
        this.TITLE = "AFFILIATE_TITLE";
        this.PRICE = "AFFILIATE_PRICE";
        this.RELEVANCY = "AFFILIATE_RELEVANCY";
        this.POPULARITY = "AFFILIATE_POPULARITY";
    }
    function staticGet_instance() {
        if (!("AdvertisementSearchData.instance" in ::jstatic)) {
            ::jstatic["AdvertisementSearchData.instance"] <- null;
            ::jstatic["AdvertisementSearchData.instance"] <- ::AdvertisementSearchData().jinit_AdvertisementSearchData_0();
        }
        return ::jstatic["AdvertisementSearchData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AdvertisementSearchData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AdvertisementSearchData.staticGet_instance();
    }
    

    function jinit_AdvertisementSearchData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementSearchData();
        return this;
    }
}


