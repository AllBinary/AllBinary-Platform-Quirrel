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

::OrderHistoryData <- class(::JObject) {
    static jclassname = "OrderHistoryData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.order";
    static jinterfaces = " ";

    function initFields_OrderHistoryData() {
    }

    function jinit_OrderHistoryData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderHistoryData();
        return this;
    }
    function staticGet_MAXIDLEN() {
        if (!("OrderHistoryData.MAXIDLEN" in ::jstatic)) {
            ::jstatic["OrderHistoryData.MAXIDLEN"] <- 0;
            ::jstatic["OrderHistoryData.MAXIDLEN"] <- 19;
        }
        return ::jstatic["OrderHistoryData.MAXIDLEN"];
    }
    function staticSet_MAXIDLEN(value) {
        ::jstatic["OrderHistoryData.MAXIDLEN"] <- value;
        return value;
    };
    function staticGet_DATEDELTA() {
        if (!("OrderHistoryData.DATEDELTA" in ::jstatic)) {
            ::jstatic["OrderHistoryData.DATEDELTA"] <- null;
            ::jstatic["OrderHistoryData.DATEDELTA"] <- "DATE_DELTA";
        }
        return ::jstatic["OrderHistoryData.DATEDELTA"];
    }
    function staticSet_DATEDELTA(value) {
        ::jstatic["OrderHistoryData.DATEDELTA"] <- value;
        return value;
    };
    function staticGet_DATETYPE() {
        if (!("OrderHistoryData.DATETYPE" in ::jstatic)) {
            ::jstatic["OrderHistoryData.DATETYPE"] <- null;
            ::jstatic["OrderHistoryData.DATETYPE"] <- "DATE_TYPE";
        }
        return ::jstatic["OrderHistoryData.DATETYPE"];
    }
    function staticSet_DATETYPE(value) {
        ::jstatic["OrderHistoryData.DATETYPE"] <- value;
        return value;
    };
    function staticGet_TYPELONG() {
        if (!("OrderHistoryData.TYPELONG" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TYPELONG"] <- null;
            ::jstatic["OrderHistoryData.TYPELONG"] <- "TYPE_LONG";
        }
        return ::jstatic["OrderHistoryData.TYPELONG"];
    }
    function staticSet_TYPELONG(value) {
        ::jstatic["OrderHistoryData.TYPELONG"] <- value;
        return value;
    };
    function staticGet_TYPECAESAR() {
        if (!("OrderHistoryData.TYPECAESAR" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TYPECAESAR"] <- null;
            ::jstatic["OrderHistoryData.TYPECAESAR"] <- "TYPE_CAESAR";
        }
        return ::jstatic["OrderHistoryData.TYPECAESAR"];
    }
    function staticSet_TYPECAESAR(value) {
        ::jstatic["OrderHistoryData.TYPECAESAR"] <- value;
        return value;
    };
    function staticGet_TODATE() {
        if (!("OrderHistoryData.TODATE" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TODATE"] <- null;
            ::jstatic["OrderHistoryData.TODATE"] <- "TO_DATE";
        }
        return ::jstatic["OrderHistoryData.TODATE"];
    }
    function staticSet_TODATE(value) {
        ::jstatic["OrderHistoryData.TODATE"] <- value;
        return value;
    };
    function staticGet_FROMHOUR() {
        if (!("OrderHistoryData.FROMHOUR" in ::jstatic)) {
            ::jstatic["OrderHistoryData.FROMHOUR"] <- null;
            ::jstatic["OrderHistoryData.FROMHOUR"] <- "FROM_HOUR";
        }
        return ::jstatic["OrderHistoryData.FROMHOUR"];
    }
    function staticSet_FROMHOUR(value) {
        ::jstatic["OrderHistoryData.FROMHOUR"] <- value;
        return value;
    };
    function staticGet_FROMDAY() {
        if (!("OrderHistoryData.FROMDAY" in ::jstatic)) {
            ::jstatic["OrderHistoryData.FROMDAY"] <- null;
            ::jstatic["OrderHistoryData.FROMDAY"] <- "FROM_DAY";
        }
        return ::jstatic["OrderHistoryData.FROMDAY"];
    }
    function staticSet_FROMDAY(value) {
        ::jstatic["OrderHistoryData.FROMDAY"] <- value;
        return value;
    };
    function staticGet_FROMMONTH() {
        if (!("OrderHistoryData.FROMMONTH" in ::jstatic)) {
            ::jstatic["OrderHistoryData.FROMMONTH"] <- null;
            ::jstatic["OrderHistoryData.FROMMONTH"] <- "FROM_MONTH";
        }
        return ::jstatic["OrderHistoryData.FROMMONTH"];
    }
    function staticSet_FROMMONTH(value) {
        ::jstatic["OrderHistoryData.FROMMONTH"] <- value;
        return value;
    };
    function staticGet_FROMYEAR() {
        if (!("OrderHistoryData.FROMYEAR" in ::jstatic)) {
            ::jstatic["OrderHistoryData.FROMYEAR"] <- null;
            ::jstatic["OrderHistoryData.FROMYEAR"] <- "FROM_YEAR";
        }
        return ::jstatic["OrderHistoryData.FROMYEAR"];
    }
    function staticSet_FROMYEAR(value) {
        ::jstatic["OrderHistoryData.FROMYEAR"] <- value;
        return value;
    };
    function staticGet_TOHOUR() {
        if (!("OrderHistoryData.TOHOUR" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TOHOUR"] <- null;
            ::jstatic["OrderHistoryData.TOHOUR"] <- "TO_HOUR";
        }
        return ::jstatic["OrderHistoryData.TOHOUR"];
    }
    function staticSet_TOHOUR(value) {
        ::jstatic["OrderHistoryData.TOHOUR"] <- value;
        return value;
    };
    function staticGet_TODAY() {
        if (!("OrderHistoryData.TODAY" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TODAY"] <- null;
            ::jstatic["OrderHistoryData.TODAY"] <- "TO_DAY";
        }
        return ::jstatic["OrderHistoryData.TODAY"];
    }
    function staticSet_TODAY(value) {
        ::jstatic["OrderHistoryData.TODAY"] <- value;
        return value;
    };
    function staticGet_TOMONTH() {
        if (!("OrderHistoryData.TOMONTH" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TOMONTH"] <- null;
            ::jstatic["OrderHistoryData.TOMONTH"] <- "TO_MONTH";
        }
        return ::jstatic["OrderHistoryData.TOMONTH"];
    }
    function staticSet_TOMONTH(value) {
        ::jstatic["OrderHistoryData.TOMONTH"] <- value;
        return value;
    };
    function staticGet_TOYEAR() {
        if (!("OrderHistoryData.TOYEAR" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TOYEAR"] <- null;
            ::jstatic["OrderHistoryData.TOYEAR"] <- "TO_YEAR";
        }
        return ::jstatic["OrderHistoryData.TOYEAR"];
    }
    function staticSet_TOYEAR(value) {
        ::jstatic["OrderHistoryData.TOYEAR"] <- value;
        return value;
    };
    function staticGet_ORDERHISTORY() {
        if (!("OrderHistoryData.ORDERHISTORY" in ::jstatic)) {
            ::jstatic["OrderHistoryData.ORDERHISTORY"] <- null;
            ::jstatic["OrderHistoryData.ORDERHISTORY"] <- "ORDERHISTORY";
        }
        return ::jstatic["OrderHistoryData.ORDERHISTORY"];
    }
    function staticSet_ORDERHISTORY(value) {
        ::jstatic["OrderHistoryData.ORDERHISTORY"] <- value;
        return value;
    };
    function staticGet_SHIPPEDDATE() {
        if (!("OrderHistoryData.SHIPPEDDATE" in ::jstatic)) {
            ::jstatic["OrderHistoryData.SHIPPEDDATE"] <- null;
            ::jstatic["OrderHistoryData.SHIPPEDDATE"] <- "ORDERHISTORY_SHIPPED_DATE";
        }
        return ::jstatic["OrderHistoryData.SHIPPEDDATE"];
    }
    function staticSet_SHIPPEDDATE(value) {
        ::jstatic["OrderHistoryData.SHIPPEDDATE"] <- value;
        return value;
    };
    function staticGet_ORDERDATE() {
        if (!("OrderHistoryData.ORDERDATE" in ::jstatic)) {
            ::jstatic["OrderHistoryData.ORDERDATE"] <- null;
            ::jstatic["OrderHistoryData.ORDERDATE"] <- "ORDERHISTORY_ORDER_DATE";
        }
        return ::jstatic["OrderHistoryData.ORDERDATE"];
    }
    function staticSet_ORDERDATE(value) {
        ::jstatic["OrderHistoryData.ORDERDATE"] <- value;
        return value;
    };
    function staticGet_TRANSDATE() {
        if (!("OrderHistoryData.TRANSDATE" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TRANSDATE"] <- null;
            ::jstatic["OrderHistoryData.TRANSDATE"] <- "ORDERHISTORY_TRANS_DATE";
        }
        return ::jstatic["OrderHistoryData.TRANSDATE"];
    }
    function staticSet_TRANSDATE(value) {
        ::jstatic["OrderHistoryData.TRANSDATE"] <- value;
        return value;
    };
    function staticGet_CANCELDATE() {
        if (!("OrderHistoryData.CANCELDATE" in ::jstatic)) {
            ::jstatic["OrderHistoryData.CANCELDATE"] <- null;
            ::jstatic["OrderHistoryData.CANCELDATE"] <- "ORDERHISTORY_CANCEL_DATE";
        }
        return ::jstatic["OrderHistoryData.CANCELDATE"];
    }
    function staticSet_CANCELDATE(value) {
        ::jstatic["OrderHistoryData.CANCELDATE"] <- value;
        return value;
    };
    function staticGet_SHIPPEDDATEFORMATTED() {
        if (!("OrderHistoryData.SHIPPEDDATEFORMATTED" in ::jstatic)) {
            ::jstatic["OrderHistoryData.SHIPPEDDATEFORMATTED"] <- null;
            ::jstatic["OrderHistoryData.SHIPPEDDATEFORMATTED"] <- "ORDERHISTORY_SHIPPED_DATE_FORMATTED";
        }
        return ::jstatic["OrderHistoryData.SHIPPEDDATEFORMATTED"];
    }
    function staticSet_SHIPPEDDATEFORMATTED(value) {
        ::jstatic["OrderHistoryData.SHIPPEDDATEFORMATTED"] <- value;
        return value;
    };
    function staticGet_ORDERDATEFORMATTED() {
        if (!("OrderHistoryData.ORDERDATEFORMATTED" in ::jstatic)) {
            ::jstatic["OrderHistoryData.ORDERDATEFORMATTED"] <- null;
            ::jstatic["OrderHistoryData.ORDERDATEFORMATTED"] <- "ORDERHISTORY_ORDER_DATE_FORMATTED";
        }
        return ::jstatic["OrderHistoryData.ORDERDATEFORMATTED"];
    }
    function staticSet_ORDERDATEFORMATTED(value) {
        ::jstatic["OrderHistoryData.ORDERDATEFORMATTED"] <- value;
        return value;
    };
    function staticGet_TRANSDATEFORMATTED() {
        if (!("OrderHistoryData.TRANSDATEFORMATTED" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TRANSDATEFORMATTED"] <- null;
            ::jstatic["OrderHistoryData.TRANSDATEFORMATTED"] <- "ORDERHISTORY_TRANS_DATE_FORMATTED";
        }
        return ::jstatic["OrderHistoryData.TRANSDATEFORMATTED"];
    }
    function staticSet_TRANSDATEFORMATTED(value) {
        ::jstatic["OrderHistoryData.TRANSDATEFORMATTED"] <- value;
        return value;
    };
    function staticGet_CANCELDATEFORMATTED() {
        if (!("OrderHistoryData.CANCELDATEFORMATTED" in ::jstatic)) {
            ::jstatic["OrderHistoryData.CANCELDATEFORMATTED"] <- null;
            ::jstatic["OrderHistoryData.CANCELDATEFORMATTED"] <- "ORDERHISTORY_CANCEL_DATE_FORMATTED";
        }
        return ::jstatic["OrderHistoryData.CANCELDATEFORMATTED"];
    }
    function staticSet_CANCELDATEFORMATTED(value) {
        ::jstatic["OrderHistoryData.CANCELDATEFORMATTED"] <- value;
        return value;
    };
    function staticGet_SUBTOTAL() {
        if (!("OrderHistoryData.SUBTOTAL" in ::jstatic)) {
            ::jstatic["OrderHistoryData.SUBTOTAL"] <- null;
            ::jstatic["OrderHistoryData.SUBTOTAL"] <- "ORDERHISTORY_SUB_TOTAL";
        }
        return ::jstatic["OrderHistoryData.SUBTOTAL"];
    }
    function staticSet_SUBTOTAL(value) {
        ::jstatic["OrderHistoryData.SUBTOTAL"] <- value;
        return value;
    };
    function staticGet_SHIPPINGCOST() {
        if (!("OrderHistoryData.SHIPPINGCOST" in ::jstatic)) {
            ::jstatic["OrderHistoryData.SHIPPINGCOST"] <- null;
            ::jstatic["OrderHistoryData.SHIPPINGCOST"] <- "ORDERHISTORY_SHIPPING_COST";
        }
        return ::jstatic["OrderHistoryData.SHIPPINGCOST"];
    }
    function staticSet_SHIPPINGCOST(value) {
        ::jstatic["OrderHistoryData.SHIPPINGCOST"] <- value;
        return value;
    };
    function staticGet_TAX() {
        if (!("OrderHistoryData.TAX" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TAX"] <- null;
            ::jstatic["OrderHistoryData.TAX"] <- "ORDERHISTORY_TAX";
        }
        return ::jstatic["OrderHistoryData.TAX"];
    }
    function staticSet_TAX(value) {
        ::jstatic["OrderHistoryData.TAX"] <- value;
        return value;
    };
    function staticGet_TOTAL() {
        if (!("OrderHistoryData.TOTAL" in ::jstatic)) {
            ::jstatic["OrderHistoryData.TOTAL"] <- null;
            ::jstatic["OrderHistoryData.TOTAL"] <- "ORDERHISTORY_TOTAL";
        }
        return ::jstatic["OrderHistoryData.TOTAL"];
    }
    function staticSet_TOTAL(value) {
        ::jstatic["OrderHistoryData.TOTAL"] <- value;
        return value;
    };
    function staticGet_CANCELINFO() {
        if (!("OrderHistoryData.CANCELINFO" in ::jstatic)) {
            ::jstatic["OrderHistoryData.CANCELINFO"] <- null;
            ::jstatic["OrderHistoryData.CANCELINFO"] <- "ORDERHISTORY_CANCEL_INFO";
        }
        return ::jstatic["OrderHistoryData.CANCELINFO"];
    }
    function staticSet_CANCELINFO(value) {
        ::jstatic["OrderHistoryData.CANCELINFO"] <- value;
        return value;
    };
    function staticGet_CANCELTYPE() {
        if (!("OrderHistoryData.CANCELTYPE" in ::jstatic)) {
            ::jstatic["OrderHistoryData.CANCELTYPE"] <- null;
            ::jstatic["OrderHistoryData.CANCELTYPE"] <- "ORDERHISTORY_CANCEL_TYPE";
        }
        return ::jstatic["OrderHistoryData.CANCELTYPE"];
    }
    function staticSet_CANCELTYPE(value) {
        ::jstatic["OrderHistoryData.CANCELTYPE"] <- value;
        return value;
    };
    function staticGet_STATUS() {
        if (!("OrderHistoryData.STATUS" in ::jstatic)) {
            ::jstatic["OrderHistoryData.STATUS"] <- null;
            ::jstatic["OrderHistoryData.STATUS"] <- "ORDERHISTORY_STATUS";
        }
        return ::jstatic["OrderHistoryData.STATUS"];
    }
    function staticSet_STATUS(value) {
        ::jstatic["OrderHistoryData.STATUS"] <- value;
        return value;
    };
    function staticGet_PREPROCESSINGNAME() {
        if (!("OrderHistoryData.PREPROCESSINGNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryData.PREPROCESSINGNAME"] <- null;
            ::jstatic["OrderHistoryData.PREPROCESSINGNAME"] <- "PREPROCESSING";
        }
        return ::jstatic["OrderHistoryData.PREPROCESSINGNAME"];
    }
    function staticSet_PREPROCESSINGNAME(value) {
        ::jstatic["OrderHistoryData.PREPROCESSINGNAME"] <- value;
        return value;
    };
    function staticGet_PROCESSINGNAME() {
        if (!("OrderHistoryData.PROCESSINGNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryData.PROCESSINGNAME"] <- null;
            ::jstatic["OrderHistoryData.PROCESSINGNAME"] <- "PROCESSING";
        }
        return ::jstatic["OrderHistoryData.PROCESSINGNAME"];
    }
    function staticSet_PROCESSINGNAME(value) {
        ::jstatic["OrderHistoryData.PROCESSINGNAME"] <- value;
        return value;
    };
    function staticGet_CANCELLEDNAME() {
        if (!("OrderHistoryData.CANCELLEDNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryData.CANCELLEDNAME"] <- null;
            ::jstatic["OrderHistoryData.CANCELLEDNAME"] <- "CANCELLED";
        }
        return ::jstatic["OrderHistoryData.CANCELLEDNAME"];
    }
    function staticSet_CANCELLEDNAME(value) {
        ::jstatic["OrderHistoryData.CANCELLEDNAME"] <- value;
        return value;
    };
    function staticGet_PARTIALLYSHIPPEDNAME() {
        if (!("OrderHistoryData.PARTIALLYSHIPPEDNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryData.PARTIALLYSHIPPEDNAME"] <- null;
            ::jstatic["OrderHistoryData.PARTIALLYSHIPPEDNAME"] <- "PARTIALLYSHIPPED";
        }
        return ::jstatic["OrderHistoryData.PARTIALLYSHIPPEDNAME"];
    }
    function staticSet_PARTIALLYSHIPPEDNAME(value) {
        ::jstatic["OrderHistoryData.PARTIALLYSHIPPEDNAME"] <- value;
        return value;
    };
    function staticGet_SHIPPEDNAME() {
        if (!("OrderHistoryData.SHIPPEDNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryData.SHIPPEDNAME"] <- null;
            ::jstatic["OrderHistoryData.SHIPPEDNAME"] <- "SHIPPED";
        }
        return ::jstatic["OrderHistoryData.SHIPPEDNAME"];
    }
    function staticSet_SHIPPEDNAME(value) {
        ::jstatic["OrderHistoryData.SHIPPEDNAME"] <- value;
        return value;
    };
    function staticGet_PREPROCESSING() {
        if (!("OrderHistoryData.PREPROCESSING" in ::jstatic)) {
            ::jstatic["OrderHistoryData.PREPROCESSING"] <- null;
            ::jstatic["OrderHistoryData.PREPROCESSING"] <- "Order Preprocessing";
        }
        return ::jstatic["OrderHistoryData.PREPROCESSING"];
    }
    function staticSet_PREPROCESSING(value) {
        ::jstatic["OrderHistoryData.PREPROCESSING"] <- value;
        return value;
    };
    function staticGet_PROCESSING() {
        if (!("OrderHistoryData.PROCESSING" in ::jstatic)) {
            ::jstatic["OrderHistoryData.PROCESSING"] <- null;
            ::jstatic["OrderHistoryData.PROCESSING"] <- "Order Processing";
        }
        return ::jstatic["OrderHistoryData.PROCESSING"];
    }
    function staticSet_PROCESSING(value) {
        ::jstatic["OrderHistoryData.PROCESSING"] <- value;
        return value;
    };
    function staticGet_CANCELLED() {
        if (!("OrderHistoryData.CANCELLED" in ::jstatic)) {
            ::jstatic["OrderHistoryData.CANCELLED"] <- null;
            ::jstatic["OrderHistoryData.CANCELLED"] <- "Order Cancelled";
        }
        return ::jstatic["OrderHistoryData.CANCELLED"];
    }
    function staticSet_CANCELLED(value) {
        ::jstatic["OrderHistoryData.CANCELLED"] <- value;
        return value;
    };
    function staticGet_PARTIALLYSHIPPED() {
        if (!("OrderHistoryData.PARTIALLYSHIPPED" in ::jstatic)) {
            ::jstatic["OrderHistoryData.PARTIALLYSHIPPED"] <- null;
            ::jstatic["OrderHistoryData.PARTIALLYSHIPPED"] <- "Order Partially Shipped";
        }
        return ::jstatic["OrderHistoryData.PARTIALLYSHIPPED"];
    }
    function staticSet_PARTIALLYSHIPPED(value) {
        ::jstatic["OrderHistoryData.PARTIALLYSHIPPED"] <- value;
        return value;
    };
    function staticGet_SHIPPED() {
        if (!("OrderHistoryData.SHIPPED" in ::jstatic)) {
            ::jstatic["OrderHistoryData.SHIPPED"] <- null;
            ::jstatic["OrderHistoryData.SHIPPED"] <- "Order Shipped";
        }
        return ::jstatic["OrderHistoryData.SHIPPED"];
    }
    function staticSet_SHIPPED(value) {
        ::jstatic["OrderHistoryData.SHIPPED"] <- value;
        return value;
    };
    function staticGet_SETSTATUS() {
        if (!("OrderHistoryData.SETSTATUS" in ::jstatic)) {
            ::jstatic["OrderHistoryData.SETSTATUS"] <- null;
            ::jstatic["OrderHistoryData.SETSTATUS"] <- "Set Status";
        }
        return ::jstatic["OrderHistoryData.SETSTATUS"];
    }
    function staticSet_SETSTATUS(value) {
        ::jstatic["OrderHistoryData.SETSTATUS"] <- value;
        return value;
    };
}


