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

::AdvertisementAreaData <- class(::JObject) {
    static jclassname = "AdvertisementAreaData";
    static jpackage = "org.allbinary.business.advertisement.area";
    static jinterfaces = " ";
    NAME = null;
    DESCRIPTION = null;
    CONSTRAINTS = null;

    function initFields_AdvertisementAreaData() {
        this.NAME = "ADVERTISEMENT_NAME";
        this.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION";
        this.CONSTRAINTS = "ADVERTISEMENT_CONSTRAINTS";
    }
    function staticGet_instance() {
        if (!("AdvertisementAreaData.instance" in ::jstatic)) {
            ::jstatic["AdvertisementAreaData.instance"] <- null;
            ::jstatic["AdvertisementAreaData.instance"] <- ::AdvertisementAreaData().jinit_AdvertisementAreaData_0();
        }
        return ::jstatic["AdvertisementAreaData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AdvertisementAreaData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AdvertisementAreaData.staticGet_instance();
    }
    

    function jinit_AdvertisementAreaData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementAreaData();
        return this;
    }
}


