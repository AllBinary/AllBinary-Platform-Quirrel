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
// package org.allbinary.business.advertisement

::AdvertisementData <- class(::JObject) {
    static jclassname = "AdvertisementData";
    static jpackage = "org.allbinary.business.advertisement";
    static jinterfaces = " ";
    static jclinitstate = [0, "AdvertisementData"];
    NAME = null;
    DESCRIPTION = null;

    function initFields_AdvertisementData() {
        this.NAME = "ADVERTISEMENT_NAME";
        this.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION";
    }
    function staticGet_instance() {
        if (::AdvertisementData.jclinitstate[0] != 3) {
            ::jclinit(::AdvertisementData);
            if (!("AdvertisementData.instance" in ::jstatic)) {
                ::jstatic["AdvertisementData.instance"] <- null;
                ::jstatic["AdvertisementData.instance"] <- ::AdvertisementData().jinit_AdvertisementData_0();
            }
        }
        return ::jstatic["AdvertisementData.instance"];
    }
    function staticSet_instance(value) {
        if (::AdvertisementData.jclinitstate[0] != 3) ::jclinit(::AdvertisementData);
        ::jstatic["AdvertisementData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AdvertisementData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AdvertisementData.staticGet_instance();
    }
    

    function jinit_AdvertisementData_0() {
        if (::AdvertisementData.jclinitstate[0] != 3) ::jclinit(::AdvertisementData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementData();
        return this;
    }
}


