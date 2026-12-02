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
// package org.allbinary.business.user.address

::StreetAddressData <- class(::JObject) {
    static jclassname = "StreetAddressData";
    static jpackage = "org.allbinary.business.user.address";
    static jinterfaces = " ";

    function initFields_StreetAddressData() {
    }
    function staticGet_MAX() {
        if (!("StreetAddressData.MAX" in ::jstatic)) {
            ::jstatic["StreetAddressData.MAX"] <- 0;
            ::jstatic["StreetAddressData.MAX"] <- 255;
        }
        return ::jstatic["StreetAddressData.MAX"];
    }
    function staticSet_MAX(value) {
        ::jstatic["StreetAddressData.MAX"] <- value;
        return value;
    };
    function staticGet_MIN() {
        if (!("StreetAddressData.MIN" in ::jstatic)) {
            ::jstatic["StreetAddressData.MIN"] <- 0;
            ::jstatic["StreetAddressData.MIN"] <- 0;
        }
        return ::jstatic["StreetAddressData.MIN"];
    }
    function staticSet_MIN(value) {
        ::jstatic["StreetAddressData.MIN"] <- value;
        return value;
    };
    function staticGet_FORM() {
        if (!("StreetAddressData.FORM" in ::jstatic)) {
            ::jstatic["StreetAddressData.FORM"] <- null;
            ::jstatic["StreetAddressData.FORM"] <- "FORM";
        }
        return ::jstatic["StreetAddressData.FORM"];
    }
    function staticSet_FORM(value) {
        ::jstatic["StreetAddressData.FORM"] <- value;
        return value;
    };
    function staticGet_STATES() {
        if (!("StreetAddressData.STATES" in ::jstatic)) {
            ::jstatic["StreetAddressData.STATES"] <- null;
            ::jstatic["StreetAddressData.STATES"] <- "STATES";
        }
        return ::jstatic["StreetAddressData.STATES"];
    }
    function staticSet_STATES(value) {
        ::jstatic["StreetAddressData.STATES"] <- value;
        return value;
    };
    function staticGet_NUMBEROFADDRESSES() {
        if (!("StreetAddressData.NUMBEROFADDRESSES" in ::jstatic)) {
            ::jstatic["StreetAddressData.NUMBEROFADDRESSES"] <- null;
            ::jstatic["StreetAddressData.NUMBEROFADDRESSES"] <- "STREETADDRESS_NUMBEROFADDRESSES";
        }
        return ::jstatic["StreetAddressData.NUMBEROFADDRESSES"];
    }
    function staticSet_NUMBEROFADDRESSES(value) {
        ::jstatic["StreetAddressData.NUMBEROFADDRESSES"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (!("StreetAddressData.ID" in ::jstatic)) {
            ::jstatic["StreetAddressData.ID"] <- null;
            ::jstatic["StreetAddressData.ID"] <- "STREETADDRESS_ID";
        }
        return ::jstatic["StreetAddressData.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["StreetAddressData.ID"] <- value;
        return value;
    };
    function staticGet_DEFAULT() {
        if (!("StreetAddressData.DEFAULT" in ::jstatic)) {
            ::jstatic["StreetAddressData.DEFAULT"] <- null;
            ::jstatic["StreetAddressData.DEFAULT"] <- "STREETADDRESS_DEFAULT_ADDRESS";
        }
        return ::jstatic["StreetAddressData.DEFAULT"];
    }
    function staticSet_DEFAULT(value) {
        ::jstatic["StreetAddressData.DEFAULT"] <- value;
        return value;
    };
    function staticGet_ADDRESS() {
        if (!("StreetAddressData.ADDRESS" in ::jstatic)) {
            ::jstatic["StreetAddressData.ADDRESS"] <- null;
            ::jstatic["StreetAddressData.ADDRESS"] <- "STREETADDRESS_ADDRESS";
        }
        return ::jstatic["StreetAddressData.ADDRESS"];
    }
    function staticSet_ADDRESS(value) {
        ::jstatic["StreetAddressData.ADDRESS"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("StreetAddressData.NAME" in ::jstatic)) {
            ::jstatic["StreetAddressData.NAME"] <- null;
            ::jstatic["StreetAddressData.NAME"] <- "STREETADDRESS_NAME";
        }
        return ::jstatic["StreetAddressData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["StreetAddressData.NAME"] <- value;
        return value;
    };
    function staticGet_STREET() {
        if (!("StreetAddressData.STREET" in ::jstatic)) {
            ::jstatic["StreetAddressData.STREET"] <- null;
            ::jstatic["StreetAddressData.STREET"] <- "STREETADDRESS_STREET";
        }
        return ::jstatic["StreetAddressData.STREET"];
    }
    function staticSet_STREET(value) {
        ::jstatic["StreetAddressData.STREET"] <- value;
        return value;
    };
    function staticGet_CITY() {
        if (!("StreetAddressData.CITY" in ::jstatic)) {
            ::jstatic["StreetAddressData.CITY"] <- null;
            ::jstatic["StreetAddressData.CITY"] <- "STREETADDRESS_CITY";
        }
        return ::jstatic["StreetAddressData.CITY"];
    }
    function staticSet_CITY(value) {
        ::jstatic["StreetAddressData.CITY"] <- value;
        return value;
    };
    function staticGet_STATE() {
        if (!("StreetAddressData.STATE" in ::jstatic)) {
            ::jstatic["StreetAddressData.STATE"] <- null;
            ::jstatic["StreetAddressData.STATE"] <- "STREETADDRESS_STATE";
        }
        return ::jstatic["StreetAddressData.STATE"];
    }
    function staticSet_STATE(value) {
        ::jstatic["StreetAddressData.STATE"] <- value;
        return value;
    };
    function staticGet_CODE() {
        if (!("StreetAddressData.CODE" in ::jstatic)) {
            ::jstatic["StreetAddressData.CODE"] <- null;
            ::jstatic["StreetAddressData.CODE"] <- "STREETADDRESS_CODE";
        }
        return ::jstatic["StreetAddressData.CODE"];
    }
    function staticSet_CODE(value) {
        ::jstatic["StreetAddressData.CODE"] <- value;
        return value;
    };
    function staticGet_COUNTRY() {
        if (!("StreetAddressData.COUNTRY" in ::jstatic)) {
            ::jstatic["StreetAddressData.COUNTRY"] <- null;
            ::jstatic["StreetAddressData.COUNTRY"] <- "STREETADDRESS_COUNTRY";
        }
        return ::jstatic["StreetAddressData.COUNTRY"];
    }
    function staticSet_COUNTRY(value) {
        ::jstatic["StreetAddressData.COUNTRY"] <- value;
        return value;
    };
    

    function jinit_StreetAddressData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreetAddressData();
        return this;
    }
}


