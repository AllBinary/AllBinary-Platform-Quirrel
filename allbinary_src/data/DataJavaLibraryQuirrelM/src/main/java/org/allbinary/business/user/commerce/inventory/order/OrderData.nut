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
// package org.allbinary.business.user.commerce.inventory.order

::OrderData <- class(::JObject) {
    static jclassname = "OrderData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.order";
    static jinterfaces = " ";

    function initFields_OrderData() {
    }

    function jinit_OrderData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderData();
        return this;
    }
    function staticGet_ORDERS() {
        if (!("OrderData.ORDERS" in ::jstatic)) {
            ::jstatic["OrderData.ORDERS"] <- null;
            ::jstatic["OrderData.ORDERS"] <- "ORDERS";
        }
        return ::jstatic["OrderData.ORDERS"];
    }
    function staticSet_ORDERS(value) {
        ::jstatic["OrderData.ORDERS"] <- value;
        return value;
    };
    function staticGet_ORDER() {
        if (!("OrderData.ORDER" in ::jstatic)) {
            ::jstatic["OrderData.ORDER"] <- null;
            ::jstatic["OrderData.ORDER"] <- "ORDER";
        }
        return ::jstatic["OrderData.ORDER"];
    }
    function staticSet_ORDER(value) {
        ::jstatic["OrderData.ORDER"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (!("OrderData.ID" in ::jstatic)) {
            ::jstatic["OrderData.ID"] <- null;
            ::jstatic["OrderData.ID"] <- "ORDER_ID";
        }
        return ::jstatic["OrderData.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["OrderData.ID"] <- value;
        return value;
    };
    function staticGet_CUSTOMERCOMMENT() {
        if (!("OrderData.CUSTOMERCOMMENT" in ::jstatic)) {
            ::jstatic["OrderData.CUSTOMERCOMMENT"] <- null;
            ::jstatic["OrderData.CUSTOMERCOMMENT"] <- "ORDER_CUSTOMER_COMMENT";
        }
        return ::jstatic["OrderData.CUSTOMERCOMMENT"];
    }
    function staticSet_CUSTOMERCOMMENT(value) {
        ::jstatic["OrderData.CUSTOMERCOMMENT"] <- value;
        return value;
    };
    function staticGet_CUSTOMERCANCELCOMMENT() {
        if (!("OrderData.CUSTOMERCANCELCOMMENT" in ::jstatic)) {
            ::jstatic["OrderData.CUSTOMERCANCELCOMMENT"] <- null;
            ::jstatic["OrderData.CUSTOMERCANCELCOMMENT"] <- "ORDER_CUSTOMER_CANCEL_COMMENT";
        }
        return ::jstatic["OrderData.CUSTOMERCANCELCOMMENT"];
    }
    function staticSet_CUSTOMERCANCELCOMMENT(value) {
        ::jstatic["OrderData.CUSTOMERCANCELCOMMENT"] <- value;
        return value;
    };
    function staticGet_STORECOMMENT() {
        if (!("OrderData.STORECOMMENT" in ::jstatic)) {
            ::jstatic["OrderData.STORECOMMENT"] <- null;
            ::jstatic["OrderData.STORECOMMENT"] <- "ORDER_STORE_COMMENT";
        }
        return ::jstatic["OrderData.STORECOMMENT"];
    }
    function staticSet_STORECOMMENT(value) {
        ::jstatic["OrderData.STORECOMMENT"] <- value;
        return value;
    };
    function staticGet_STORECANCELCOMMENT() {
        if (!("OrderData.STORECANCELCOMMENT" in ::jstatic)) {
            ::jstatic["OrderData.STORECANCELCOMMENT"] <- null;
            ::jstatic["OrderData.STORECANCELCOMMENT"] <- "ORDER_STORE_CANCEL_COMMENT";
        }
        return ::jstatic["OrderData.STORECANCELCOMMENT"];
    }
    function staticSet_STORECANCELCOMMENT(value) {
        ::jstatic["OrderData.STORECANCELCOMMENT"] <- value;
        return value;
    };
}


