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
// package org.allbinary.business.user.commerce.inventory.basket

::BasketData <- class(::JObject) {
    static jclassname = "BasketData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.basket";
    static jinterfaces = " ";

    function initFields_BasketData() {
    }
    function staticGet_BASKET() {
        if (!("BasketData.BASKET" in ::jstatic)) {
            ::jstatic["BasketData.BASKET"] <- null;
            ::jstatic["BasketData.BASKET"] <- "BASKET";
        }
        return ::jstatic["BasketData.BASKET"];
    }
    function staticSet_BASKET(value) {
        ::jstatic["BasketData.BASKET"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("BasketData.NAME" in ::jstatic)) {
            ::jstatic["BasketData.NAME"] <- null;
            ::jstatic["BasketData.NAME"] <- "NAME";
        }
        return ::jstatic["BasketData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["BasketData.NAME"] <- value;
        return value;
    };
    function staticGet_BASKETREVIEW() {
        if (!("BasketData.BASKETREVIEW" in ::jstatic)) {
            ::jstatic["BasketData.BASKETREVIEW"] <- null;
            ::jstatic["BasketData.BASKETREVIEW"] <- "BASKET_REVIEW";
        }
        return ::jstatic["BasketData.BASKETREVIEW"];
    }
    function staticSet_BASKETREVIEW(value) {
        ::jstatic["BasketData.BASKETREVIEW"] <- value;
        return value;
    };
    function staticGet_TOTALWEIGHT() {
        if (!("BasketData.TOTALWEIGHT" in ::jstatic)) {
            ::jstatic["BasketData.TOTALWEIGHT"] <- null;
            ::jstatic["BasketData.TOTALWEIGHT"] <- "BASKET_TOTALWEIGTH";
        }
        return ::jstatic["BasketData.TOTALWEIGHT"];
    }
    function staticSet_TOTALWEIGHT(value) {
        ::jstatic["BasketData.TOTALWEIGHT"] <- value;
        return value;
    };
    function staticGet_ITEMTOTAL() {
        if (!("BasketData.ITEMTOTAL" in ::jstatic)) {
            ::jstatic["BasketData.ITEMTOTAL"] <- null;
            ::jstatic["BasketData.ITEMTOTAL"] <- "BASKET_ITEMTOTAL";
        }
        return ::jstatic["BasketData.ITEMTOTAL"];
    }
    function staticSet_ITEMTOTAL(value) {
        ::jstatic["BasketData.ITEMTOTAL"] <- value;
        return value;
    };
    function staticGet_ITEMTOTALINBASKET() {
        if (!("BasketData.ITEMTOTALINBASKET" in ::jstatic)) {
            ::jstatic["BasketData.ITEMTOTALINBASKET"] <- null;
            ::jstatic["BasketData.ITEMTOTALINBASKET"] <- "BASKET_ITEMTOTALINBASKET";
        }
        return ::jstatic["BasketData.ITEMTOTALINBASKET"];
    }
    function staticSet_ITEMTOTALINBASKET(value) {
        ::jstatic["BasketData.ITEMTOTALINBASKET"] <- value;
        return value;
    };
    function staticGet_SUBTOTAL() {
        if (!("BasketData.SUBTOTAL" in ::jstatic)) {
            ::jstatic["BasketData.SUBTOTAL"] <- null;
            ::jstatic["BasketData.SUBTOTAL"] <- "BASKET_SUBTOTAL";
        }
        return ::jstatic["BasketData.SUBTOTAL"];
    }
    function staticSet_SUBTOTAL(value) {
        ::jstatic["BasketData.SUBTOTAL"] <- value;
        return value;
    };
    function staticGet_ISEMPTY() {
        if (!("BasketData.ISEMPTY" in ::jstatic)) {
            ::jstatic["BasketData.ISEMPTY"] <- null;
            ::jstatic["BasketData.ISEMPTY"] <- "BASKET_ISEMPTY";
        }
        return ::jstatic["BasketData.ISEMPTY"];
    }
    function staticSet_ISEMPTY(value) {
        ::jstatic["BasketData.ISEMPTY"] <- value;
        return value;
    };
    function staticGet_INSERT() {
        if (!("BasketData.INSERT" in ::jstatic)) {
            ::jstatic["BasketData.INSERT"] <- null;
            ::jstatic["BasketData.INSERT"] <- "BASKET_INSERT";
        }
        return ::jstatic["BasketData.INSERT"];
    }
    function staticSet_INSERT(value) {
        ::jstatic["BasketData.INSERT"] <- value;
        return value;
    };
    function staticGet_DELETE() {
        if (!("BasketData.DELETE" in ::jstatic)) {
            ::jstatic["BasketData.DELETE"] <- null;
            ::jstatic["BasketData.DELETE"] <- "BASKET_DELETE";
        }
        return ::jstatic["BasketData.DELETE"];
    }
    function staticSet_DELETE(value) {
        ::jstatic["BasketData.DELETE"] <- value;
        return value;
    };
    function staticGet_ADJUST() {
        if (!("BasketData.ADJUST" in ::jstatic)) {
            ::jstatic["BasketData.ADJUST"] <- null;
            ::jstatic["BasketData.ADJUST"] <- "BASKET_ADJUST";
        }
        return ::jstatic["BasketData.ADJUST"];
    }
    function staticSet_ADJUST(value) {
        ::jstatic["BasketData.ADJUST"] <- value;
        return value;
    };
    

    function jinit_BasketData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasketData();
        return this;
    }
}


