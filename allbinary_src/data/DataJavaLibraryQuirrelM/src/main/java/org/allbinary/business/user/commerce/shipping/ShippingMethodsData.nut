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
// package org.allbinary.business.user.commerce.shipping

::ShippingMethodsData <- class(::JObject) {
    static jclassname = "ShippingMethodsData";
    static jpackage = "org.allbinary.business.user.commerce.shipping";
    static jinterfaces = " ";

    function initFields_ShippingMethodsData() {
    }

    function jinit_ShippingMethodsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingMethodsData();
        return this;
    }
    function staticGet_SHIPPINGMETHODSORDERSUMMARIES() {
        if (!("ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES"] <- null;
            ::jstatic["ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES"] <- "SHIPPINGMETHODS_ORDERSUMMARIES";
        }
        return ::jstatic["ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES"];
    }
    function staticSet_SHIPPINGMETHODSORDERSUMMARIES(value) {
        ::jstatic["ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES"] <- value;
        return value;
    };
    function staticGet_SHIPPINGMETHODORDERSUMMARY() {
        if (!("ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY"] <- null;
            ::jstatic["ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY"] <- "SHIPPINGMETHOD_ORDERSUMMARY";
        }
        return ::jstatic["ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY"];
    }
    function staticSet_SHIPPINGMETHODORDERSUMMARY(value) {
        ::jstatic["ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY"] <- value;
        return value;
    };
    function staticGet_SHIPPINGMETHODS() {
        if (!("ShippingMethodsData.SHIPPINGMETHODS" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.SHIPPINGMETHODS"] <- null;
            ::jstatic["ShippingMethodsData.SHIPPINGMETHODS"] <- "SHIPPINGMETHODS";
        }
        return ::jstatic["ShippingMethodsData.SHIPPINGMETHODS"];
    }
    function staticSet_SHIPPINGMETHODS(value) {
        ::jstatic["ShippingMethodsData.SHIPPINGMETHODS"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("ShippingMethodsData.NAME" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.NAME"] <- null;
            ::jstatic["ShippingMethodsData.NAME"] <- "SHIPPINGMETHODS_NAME";
        }
        return ::jstatic["ShippingMethodsData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ShippingMethodsData.NAME"] <- value;
        return value;
    };
    function staticGet_SHIPPINGCOST() {
        if (!("ShippingMethodsData.SHIPPINGCOST" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.SHIPPINGCOST"] <- null;
            ::jstatic["ShippingMethodsData.SHIPPINGCOST"] <- "SHIPPINGMETHOD_SHIPPINGCOST";
        }
        return ::jstatic["ShippingMethodsData.SHIPPINGCOST"];
    }
    function staticSet_SHIPPINGCOST(value) {
        ::jstatic["ShippingMethodsData.SHIPPINGCOST"] <- value;
        return value;
    };
    function staticGet_TAXRATE() {
        if (!("ShippingMethodsData.TAXRATE" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.TAXRATE"] <- null;
            ::jstatic["ShippingMethodsData.TAXRATE"] <- "SHIPPINGMETHOD_TAXRATE";
        }
        return ::jstatic["ShippingMethodsData.TAXRATE"];
    }
    function staticSet_TAXRATE(value) {
        ::jstatic["ShippingMethodsData.TAXRATE"] <- value;
        return value;
    };
    function staticGet_SUBTOTAL() {
        if (!("ShippingMethodsData.SUBTOTAL" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.SUBTOTAL"] <- null;
            ::jstatic["ShippingMethodsData.SUBTOTAL"] <- "SHIPPINGMETHOD_SUBTOTAL";
        }
        return ::jstatic["ShippingMethodsData.SUBTOTAL"];
    }
    function staticSet_SUBTOTAL(value) {
        ::jstatic["ShippingMethodsData.SUBTOTAL"] <- value;
        return value;
    };
    function staticGet_TAX() {
        if (!("ShippingMethodsData.TAX" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.TAX"] <- null;
            ::jstatic["ShippingMethodsData.TAX"] <- "SHIPPINGMETHOD_TAX";
        }
        return ::jstatic["ShippingMethodsData.TAX"];
    }
    function staticSet_TAX(value) {
        ::jstatic["ShippingMethodsData.TAX"] <- value;
        return value;
    };
    function staticGet_TOTAL() {
        if (!("ShippingMethodsData.TOTAL" in ::jstatic)) {
            ::jstatic["ShippingMethodsData.TOTAL"] <- null;
            ::jstatic["ShippingMethodsData.TOTAL"] <- "SHIPPINGMETHOD_TOTAL";
        }
        return ::jstatic["ShippingMethodsData.TOTAL"];
    }
    function staticSet_TOTAL(value) {
        ::jstatic["ShippingMethodsData.TOTAL"] <- value;
        return value;
    };
}


