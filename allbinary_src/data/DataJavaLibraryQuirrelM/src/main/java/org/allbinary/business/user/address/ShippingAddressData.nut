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

::ShippingAddressData <- class(::JObject) {
    static jclassname = "ShippingAddressData";
    static jpackage = "org.allbinary.business.user.address";
    static jinterfaces = " ";

    function initFields_ShippingAddressData() {
    }
    function staticGet_SETTOBILLINGADDRESS() {
        if (!("ShippingAddressData.SETTOBILLINGADDRESS" in ::jstatic)) {
            ::jstatic["ShippingAddressData.SETTOBILLINGADDRESS"] <- null;
            ::jstatic["ShippingAddressData.SETTOBILLINGADDRESS"] <- "Set To Billing Address";
        }
        return ::jstatic["ShippingAddressData.SETTOBILLINGADDRESS"];
    }
    function staticSet_SETTOBILLINGADDRESS(value) {
        ::jstatic["ShippingAddressData.SETTOBILLINGADDRESS"] <- value;
        return value;
    };
    function staticGet_SELECT() {
        if (!("ShippingAddressData.SELECT" in ::jstatic)) {
            ::jstatic["ShippingAddressData.SELECT"] <- null;
            ::jstatic["ShippingAddressData.SELECT"] <- "Select Shipping Address";
        }
        return ::jstatic["ShippingAddressData.SELECT"];
    }
    function staticSet_SELECT(value) {
        ::jstatic["ShippingAddressData.SELECT"] <- value;
        return value;
    };
    function staticGet_SELECTNAME() {
        if (!("ShippingAddressData.SELECTNAME" in ::jstatic)) {
            ::jstatic["ShippingAddressData.SELECTNAME"] <- null;
            ::jstatic["ShippingAddressData.SELECTNAME"] <- "SELECTSHIPPINGADDRESS";
        }
        return ::jstatic["ShippingAddressData.SELECTNAME"];
    }
    function staticSet_SELECTNAME(value) {
        ::jstatic["ShippingAddressData.SELECTNAME"] <- value;
        return value;
    };
    function staticGet_MULTIPLE() {
        if (!("ShippingAddressData.MULTIPLE" in ::jstatic)) {
            ::jstatic["ShippingAddressData.MULTIPLE"] <- null;
            ::jstatic["ShippingAddressData.MULTIPLE"] <- "SHIPPINGADDRESSES";
        }
        return ::jstatic["ShippingAddressData.MULTIPLE"];
    }
    function staticSet_MULTIPLE(value) {
        ::jstatic["ShippingAddressData.MULTIPLE"] <- value;
        return value;
    };
    function staticGet_SHIPPINGADDRESSES() {
        if (!("ShippingAddressData.SHIPPINGADDRESSES" in ::jstatic)) {
            ::jstatic["ShippingAddressData.SHIPPINGADDRESSES"] <- null;
            ::jstatic["ShippingAddressData.SHIPPINGADDRESSES"] <- "SHIPPINGADDRESSES";
        }
        return ::jstatic["ShippingAddressData.SHIPPINGADDRESSES"];
    }
    function staticSet_SHIPPINGADDRESSES(value) {
        ::jstatic["ShippingAddressData.SHIPPINGADDRESSES"] <- value;
        return value;
    };
    function staticGet_SHIPPINGADDRESS() {
        if (!("ShippingAddressData.SHIPPINGADDRESS" in ::jstatic)) {
            ::jstatic["ShippingAddressData.SHIPPINGADDRESS"] <- null;
            ::jstatic["ShippingAddressData.SHIPPINGADDRESS"] <- "SHIPPINGADDRESS";
        }
        return ::jstatic["ShippingAddressData.SHIPPINGADDRESS"];
    }
    function staticSet_SHIPPINGADDRESS(value) {
        ::jstatic["ShippingAddressData.SHIPPINGADDRESS"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (!("ShippingAddressData.ID" in ::jstatic)) {
            ::jstatic["ShippingAddressData.ID"] <- null;
            ::jstatic["ShippingAddressData.ID"] <- "SHIPPINGADDRESS_ID";
        }
        return ::jstatic["ShippingAddressData.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["ShippingAddressData.ID"] <- value;
        return value;
    };
    function staticGet_ADDRESS() {
        if (!("ShippingAddressData.ADDRESS" in ::jstatic)) {
            ::jstatic["ShippingAddressData.ADDRESS"] <- null;
            ::jstatic["ShippingAddressData.ADDRESS"] <- "SHIPPINGADDRESS_ADDRESS";
        }
        return ::jstatic["ShippingAddressData.ADDRESS"];
    }
    function staticSet_ADDRESS(value) {
        ::jstatic["ShippingAddressData.ADDRESS"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("ShippingAddressData.NAME" in ::jstatic)) {
            ::jstatic["ShippingAddressData.NAME"] <- null;
            ::jstatic["ShippingAddressData.NAME"] <- "SHIPPINGADDRESS_NAME";
        }
        return ::jstatic["ShippingAddressData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ShippingAddressData.NAME"] <- value;
        return value;
    };
    function staticGet_STREET() {
        if (!("ShippingAddressData.STREET" in ::jstatic)) {
            ::jstatic["ShippingAddressData.STREET"] <- null;
            ::jstatic["ShippingAddressData.STREET"] <- "SHIPPINGADDRESS_STREET";
        }
        return ::jstatic["ShippingAddressData.STREET"];
    }
    function staticSet_STREET(value) {
        ::jstatic["ShippingAddressData.STREET"] <- value;
        return value;
    };
    function staticGet_CITY() {
        if (!("ShippingAddressData.CITY" in ::jstatic)) {
            ::jstatic["ShippingAddressData.CITY"] <- null;
            ::jstatic["ShippingAddressData.CITY"] <- "SHIPPINGADDRESS_CITY";
        }
        return ::jstatic["ShippingAddressData.CITY"];
    }
    function staticSet_CITY(value) {
        ::jstatic["ShippingAddressData.CITY"] <- value;
        return value;
    };
    function staticGet_STATE() {
        if (!("ShippingAddressData.STATE" in ::jstatic)) {
            ::jstatic["ShippingAddressData.STATE"] <- null;
            ::jstatic["ShippingAddressData.STATE"] <- "SHIPPINGADDRESS_STATE";
        }
        return ::jstatic["ShippingAddressData.STATE"];
    }
    function staticSet_STATE(value) {
        ::jstatic["ShippingAddressData.STATE"] <- value;
        return value;
    };
    function staticGet_CODE() {
        if (!("ShippingAddressData.CODE" in ::jstatic)) {
            ::jstatic["ShippingAddressData.CODE"] <- null;
            ::jstatic["ShippingAddressData.CODE"] <- "SHIPPINGADDRESS_CODE";
        }
        return ::jstatic["ShippingAddressData.CODE"];
    }
    function staticSet_CODE(value) {
        ::jstatic["ShippingAddressData.CODE"] <- value;
        return value;
    };
    function staticGet_COUNTRY() {
        if (!("ShippingAddressData.COUNTRY" in ::jstatic)) {
            ::jstatic["ShippingAddressData.COUNTRY"] <- null;
            ::jstatic["ShippingAddressData.COUNTRY"] <- "SHIPPINGADDRESS_COUNTRY";
        }
        return ::jstatic["ShippingAddressData.COUNTRY"];
    }
    function staticSet_COUNTRY(value) {
        ::jstatic["ShippingAddressData.COUNTRY"] <- value;
        return value;
    };
    function staticGet_TAX() {
        if (!("ShippingAddressData.TAX" in ::jstatic)) {
            ::jstatic["ShippingAddressData.TAX"] <- null;
            ::jstatic["ShippingAddressData.TAX"] <- "SHIPPINGADDRESS_TAX";
        }
        return ::jstatic["ShippingAddressData.TAX"];
    }
    function staticSet_TAX(value) {
        ::jstatic["ShippingAddressData.TAX"] <- value;
        return value;
    };
    

    function jinit_ShippingAddressData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingAddressData();
        return this;
    }
}


