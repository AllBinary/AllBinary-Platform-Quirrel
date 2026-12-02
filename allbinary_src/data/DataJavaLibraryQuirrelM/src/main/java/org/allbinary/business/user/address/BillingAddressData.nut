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

::BillingAddressData <- class(::JObject) {
    static jclassname = "BillingAddressData";
    static jpackage = "org.allbinary.business.user.address";
    static jinterfaces = " ";

    function initFields_BillingAddressData() {
    }
    function staticGet_MAX() {
        if (!("BillingAddressData.MAX" in ::jstatic)) {
            ::jstatic["BillingAddressData.MAX"] <- 0;
            ::jstatic["BillingAddressData.MAX"] <- 255;
        }
        return ::jstatic["BillingAddressData.MAX"];
    }
    function staticSet_MAX(value) {
        ::jstatic["BillingAddressData.MAX"] <- value;
        return value;
    };
    function staticGet_MIN() {
        if (!("BillingAddressData.MIN" in ::jstatic)) {
            ::jstatic["BillingAddressData.MIN"] <- 0;
            ::jstatic["BillingAddressData.MIN"] <- 0;
        }
        return ::jstatic["BillingAddressData.MIN"];
    }
    function staticSet_MIN(value) {
        ::jstatic["BillingAddressData.MIN"] <- value;
        return value;
    };
    function staticGet_MULTIPLE() {
        if (!("BillingAddressData.MULTIPLE" in ::jstatic)) {
            ::jstatic["BillingAddressData.MULTIPLE"] <- null;
            ::jstatic["BillingAddressData.MULTIPLE"] <- "BILLINGADDRESSES";
        }
        return ::jstatic["BillingAddressData.MULTIPLE"];
    }
    function staticSet_MULTIPLE(value) {
        ::jstatic["BillingAddressData.MULTIPLE"] <- value;
        return value;
    };
    function staticGet_STATES() {
        if (!("BillingAddressData.STATES" in ::jstatic)) {
            ::jstatic["BillingAddressData.STATES"] <- null;
            ::jstatic["BillingAddressData.STATES"] <- "BILLINGADDRESS_STATES";
        }
        return ::jstatic["BillingAddressData.STATES"];
    }
    function staticSet_STATES(value) {
        ::jstatic["BillingAddressData.STATES"] <- value;
        return value;
    };
    function staticGet_SETTOSHIPPINGADDRESS() {
        if (!("BillingAddressData.SETTOSHIPPINGADDRESS" in ::jstatic)) {
            ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESS"] <- null;
            ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESS"] <- "Set To Shipping Address";
        }
        return ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESS"];
    }
    function staticSet_SETTOSHIPPINGADDRESS(value) {
        ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESS"] <- value;
        return value;
    };
    function staticGet_SELECT() {
        if (!("BillingAddressData.SELECT" in ::jstatic)) {
            ::jstatic["BillingAddressData.SELECT"] <- null;
            ::jstatic["BillingAddressData.SELECT"] <- "Select Billing Address";
        }
        return ::jstatic["BillingAddressData.SELECT"];
    }
    function staticSet_SELECT(value) {
        ::jstatic["BillingAddressData.SELECT"] <- value;
        return value;
    };
    function staticGet_SETTOSHIPPINGADDRESSNAME() {
        if (!("BillingAddressData.SETTOSHIPPINGADDRESSNAME" in ::jstatic)) {
            ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESSNAME"] <- null;
            ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESSNAME"] <- "SETTOSHIPPINGADDRESS";
        }
        return ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESSNAME"];
    }
    function staticSet_SETTOSHIPPINGADDRESSNAME(value) {
        ::jstatic["BillingAddressData.SETTOSHIPPINGADDRESSNAME"] <- value;
        return value;
    };
    function staticGet_BILLINGADDRESSES() {
        if (!("BillingAddressData.BILLINGADDRESSES" in ::jstatic)) {
            ::jstatic["BillingAddressData.BILLINGADDRESSES"] <- null;
            ::jstatic["BillingAddressData.BILLINGADDRESSES"] <- "BILLINGADDRESSES";
        }
        return ::jstatic["BillingAddressData.BILLINGADDRESSES"];
    }
    function staticSet_BILLINGADDRESSES(value) {
        ::jstatic["BillingAddressData.BILLINGADDRESSES"] <- value;
        return value;
    };
    function staticGet_BILLINGADDRESS() {
        if (!("BillingAddressData.BILLINGADDRESS" in ::jstatic)) {
            ::jstatic["BillingAddressData.BILLINGADDRESS"] <- null;
            ::jstatic["BillingAddressData.BILLINGADDRESS"] <- "BILLINGADDRESS";
        }
        return ::jstatic["BillingAddressData.BILLINGADDRESS"];
    }
    function staticSet_BILLINGADDRESS(value) {
        ::jstatic["BillingAddressData.BILLINGADDRESS"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (!("BillingAddressData.ID" in ::jstatic)) {
            ::jstatic["BillingAddressData.ID"] <- null;
            ::jstatic["BillingAddressData.ID"] <- "BILLINGADDRESS_ID";
        }
        return ::jstatic["BillingAddressData.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["BillingAddressData.ID"] <- value;
        return value;
    };
    function staticGet_ADDRESS() {
        if (!("BillingAddressData.ADDRESS" in ::jstatic)) {
            ::jstatic["BillingAddressData.ADDRESS"] <- null;
            ::jstatic["BillingAddressData.ADDRESS"] <- "BILLINGADDRESS_ADDRESS";
        }
        return ::jstatic["BillingAddressData.ADDRESS"];
    }
    function staticSet_ADDRESS(value) {
        ::jstatic["BillingAddressData.ADDRESS"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("BillingAddressData.NAME" in ::jstatic)) {
            ::jstatic["BillingAddressData.NAME"] <- null;
            ::jstatic["BillingAddressData.NAME"] <- "BILLINGADDRESS_NAME";
        }
        return ::jstatic["BillingAddressData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["BillingAddressData.NAME"] <- value;
        return value;
    };
    function staticGet_STREET() {
        if (!("BillingAddressData.STREET" in ::jstatic)) {
            ::jstatic["BillingAddressData.STREET"] <- null;
            ::jstatic["BillingAddressData.STREET"] <- "BILLINGADDRESS_STREET";
        }
        return ::jstatic["BillingAddressData.STREET"];
    }
    function staticSet_STREET(value) {
        ::jstatic["BillingAddressData.STREET"] <- value;
        return value;
    };
    function staticGet_CITY() {
        if (!("BillingAddressData.CITY" in ::jstatic)) {
            ::jstatic["BillingAddressData.CITY"] <- null;
            ::jstatic["BillingAddressData.CITY"] <- "BILLINGADDRESS_CITY";
        }
        return ::jstatic["BillingAddressData.CITY"];
    }
    function staticSet_CITY(value) {
        ::jstatic["BillingAddressData.CITY"] <- value;
        return value;
    };
    function staticGet_STATE() {
        if (!("BillingAddressData.STATE" in ::jstatic)) {
            ::jstatic["BillingAddressData.STATE"] <- null;
            ::jstatic["BillingAddressData.STATE"] <- "BILLINGADDRESS_STATE";
        }
        return ::jstatic["BillingAddressData.STATE"];
    }
    function staticSet_STATE(value) {
        ::jstatic["BillingAddressData.STATE"] <- value;
        return value;
    };
    function staticGet_CODE() {
        if (!("BillingAddressData.CODE" in ::jstatic)) {
            ::jstatic["BillingAddressData.CODE"] <- null;
            ::jstatic["BillingAddressData.CODE"] <- "BILLINGADDRESS_CODE";
        }
        return ::jstatic["BillingAddressData.CODE"];
    }
    function staticSet_CODE(value) {
        ::jstatic["BillingAddressData.CODE"] <- value;
        return value;
    };
    function staticGet_COUNTRY() {
        if (!("BillingAddressData.COUNTRY" in ::jstatic)) {
            ::jstatic["BillingAddressData.COUNTRY"] <- null;
            ::jstatic["BillingAddressData.COUNTRY"] <- "BILLINGADDRESS_COUNTRY";
        }
        return ::jstatic["BillingAddressData.COUNTRY"];
    }
    function staticSet_COUNTRY(value) {
        ::jstatic["BillingAddressData.COUNTRY"] <- value;
        return value;
    };
    

    function jinit_BillingAddressData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BillingAddressData();
        return this;
    }
}


