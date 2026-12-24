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
    static jclinitstate = [0, "AdvertisementAreaData"];
    NAME = null;
    DESCRIPTION = null;
    CONSTRAINTS = null;

    function initFields_AdvertisementAreaData() {
        this.NAME = "ADVERTISEMENT_NAME";
        this.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION";
        this.CONSTRAINTS = "ADVERTISEMENT_CONSTRAINTS";
    }
    function staticGet_instance() {
        if (::AdvertisementAreaData.jclinitstate[0] != 3) {
            ::jclinit(::AdvertisementAreaData);
            if (!("AdvertisementAreaData.instance" in ::jstatic)) {
                ::jstatic["AdvertisementAreaData.instance"] <- null;
                ::jstatic["AdvertisementAreaData.instance"] <- ::AdvertisementAreaData().jinit_AdvertisementAreaData_0();
            }
        }
        return ::jstatic["AdvertisementAreaData.instance"];
    }
    function staticSet_instance(value) {
        if (::AdvertisementAreaData.jclinitstate[0] != 3) ::jclinit(::AdvertisementAreaData);
        ::jstatic["AdvertisementAreaData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AdvertisementAreaData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AdvertisementAreaData.staticGet_instance();
    }
    

    function jinit_AdvertisementAreaData_0() {
        if (::AdvertisementAreaData.jclinitstate[0] != 3) ::jclinit(::AdvertisementAreaData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementAreaData();
        return this;
    }
}


