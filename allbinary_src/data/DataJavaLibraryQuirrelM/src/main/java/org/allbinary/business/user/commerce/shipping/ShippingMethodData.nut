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

::ShippingMethodData <- class(::JObject) {
    static jclassname = "ShippingMethodData";
    static jpackage = "org.allbinary.business.user.commerce.shipping";
    static jinterfaces = " ";

    function initFields_ShippingMethodData() {
    }
    function staticGet_DESCRIPTION() {
        if (!("ShippingMethodData.DESCRIPTION" in ::jstatic)) {
            ::jstatic["ShippingMethodData.DESCRIPTION"] <- null;
            ::jstatic["ShippingMethodData.DESCRIPTION"] <- "SHIPPINGMETHOD_DESCRIPTION";
        }
        return ::jstatic["ShippingMethodData.DESCRIPTION"];
    }
    function staticSet_DESCRIPTION(value) {
        ::jstatic["ShippingMethodData.DESCRIPTION"] <- value;
        return value;
    };
    function staticGet_DEFAULT() {
        if (!("ShippingMethodData.DEFAULT" in ::jstatic)) {
            ::jstatic["ShippingMethodData.DEFAULT"] <- null;
            ::jstatic["ShippingMethodData.DEFAULT"] <- "SHIPPINGMETHOD_DEFAULT";
        }
        return ::jstatic["ShippingMethodData.DEFAULT"];
    }
    function staticSet_DEFAULT(value) {
        ::jstatic["ShippingMethodData.DEFAULT"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("ShippingMethodData.NAME" in ::jstatic)) {
            ::jstatic["ShippingMethodData.NAME"] <- null;
            ::jstatic["ShippingMethodData.NAME"] <- "SHIPPINGMETHOD_NAME";
        }
        return ::jstatic["ShippingMethodData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ShippingMethodData.NAME"] <- value;
        return value;
    };
    function staticGet_GROUP() {
        if (!("ShippingMethodData.GROUP" in ::jstatic)) {
            ::jstatic["ShippingMethodData.GROUP"] <- null;
            ::jstatic["ShippingMethodData.GROUP"] <- "SHIPPINGMETHOD_GROUP";
        }
        return ::jstatic["ShippingMethodData.GROUP"];
    }
    function staticSet_GROUP(value) {
        ::jstatic["ShippingMethodData.GROUP"] <- value;
        return value;
    };
    function staticGet_COST() {
        if (!("ShippingMethodData.COST" in ::jstatic)) {
            ::jstatic["ShippingMethodData.COST"] <- null;
            ::jstatic["ShippingMethodData.COST"] <- "SHIPPINGMETHOD_COST";
        }
        return ::jstatic["ShippingMethodData.COST"];
    }
    function staticSet_COST(value) {
        ::jstatic["ShippingMethodData.COST"] <- value;
        return value;
    };
    

    function jinit_ShippingMethodData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingMethodData();
        return this;
    }
}


