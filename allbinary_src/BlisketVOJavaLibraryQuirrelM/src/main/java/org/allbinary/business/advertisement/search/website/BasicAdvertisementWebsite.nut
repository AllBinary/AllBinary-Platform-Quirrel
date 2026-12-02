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
// package org.allbinary.business.advertisement.search.website

::BasicAdvertisementWebsite <- class(::JObject) {
    static jclassname = "BasicAdvertisementWebsite";
    static jpackage = "org.allbinary.business.advertisement.search.website";
    static jinterfaces = " AdvertisementWebsiteInterface ";
    websiteId = null;

    function initFields_BasicAdvertisementWebsite() {
        ;
    }
    

    function jinit_BasicAdvertisementWebsite_1(websiteId) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicAdvertisementWebsite();
        this.websiteId = websiteId;
        return this;
    }
    

    function toString_0() {
        return this.websiteId;
    }
}


