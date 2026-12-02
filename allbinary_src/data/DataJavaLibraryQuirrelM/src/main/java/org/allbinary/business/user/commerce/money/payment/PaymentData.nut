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
// package org.allbinary.business.user.commerce.money.payment

::PaymentData <- class(::JObject) {
    static jclassname = "PaymentData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment";
    static jinterfaces = " ";

    function initFields_PaymentData() {
    }

    function jinit_PaymentData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentData();
        return this;
    }
    function staticGet_MIN() {
        if (!("PaymentData.MIN" in ::jstatic)) {
            ::jstatic["PaymentData.MIN"] <- 0;
            ::jstatic["PaymentData.MIN"] <- 4;
        }
        return ::jstatic["PaymentData.MIN"];
    }
    function staticSet_MIN(value) {
        ::jstatic["PaymentData.MIN"] <- value;
        return value;
    };
    function staticGet_MAX() {
        if (!("PaymentData.MAX" in ::jstatic)) {
            ::jstatic["PaymentData.MAX"] <- 0;
            ::jstatic["PaymentData.MAX"] <- 19;
        }
        return ::jstatic["PaymentData.MAX"];
    }
    function staticSet_MAX(value) {
        ::jstatic["PaymentData.MAX"] <- value;
        return value;
    };
    function staticGet_ADDNEW() {
        if (!("PaymentData.ADDNEW" in ::jstatic)) {
            ::jstatic["PaymentData.ADDNEW"] <- null;
            ::jstatic["PaymentData.ADDNEW"] <- "Add New Payment";
        }
        return ::jstatic["PaymentData.ADDNEW"];
    }
    function staticSet_ADDNEW(value) {
        ::jstatic["PaymentData.ADDNEW"] <- value;
        return value;
    };
    function staticGet_VIEW() {
        if (!("PaymentData.VIEW" in ::jstatic)) {
            ::jstatic["PaymentData.VIEW"] <- null;
            ::jstatic["PaymentData.VIEW"] <- "View Payment";
        }
        return ::jstatic["PaymentData.VIEW"];
    }
    function staticSet_VIEW(value) {
        ::jstatic["PaymentData.VIEW"] <- value;
        return value;
    };
    function staticGet_SELECT() {
        if (!("PaymentData.SELECT" in ::jstatic)) {
            ::jstatic["PaymentData.SELECT"] <- null;
            ::jstatic["PaymentData.SELECT"] <- "Select Payment";
        }
        return ::jstatic["PaymentData.SELECT"];
    }
    function staticSet_SELECT(value) {
        ::jstatic["PaymentData.SELECT"] <- value;
        return value;
    };
    function staticGet_CHANGE() {
        if (!("PaymentData.CHANGE" in ::jstatic)) {
            ::jstatic["PaymentData.CHANGE"] <- null;
            ::jstatic["PaymentData.CHANGE"] <- "Change Payment";
        }
        return ::jstatic["PaymentData.CHANGE"];
    }
    function staticSet_CHANGE(value) {
        ::jstatic["PaymentData.CHANGE"] <- value;
        return value;
    };
    function staticGet_PAYMENT() {
        if (!("PaymentData.PAYMENT" in ::jstatic)) {
            ::jstatic["PaymentData.PAYMENT"] <- null;
            ::jstatic["PaymentData.PAYMENT"] <- "PAYMENT";
        }
        return ::jstatic["PaymentData.PAYMENT"];
    }
    function staticSet_PAYMENT(value) {
        ::jstatic["PaymentData.PAYMENT"] <- value;
        return value;
    };
    function staticGet_METHOD() {
        if (!("PaymentData.METHOD" in ::jstatic)) {
            ::jstatic["PaymentData.METHOD"] <- null;
            ::jstatic["PaymentData.METHOD"] <- "PAYMENT_METHOD";
        }
        return ::jstatic["PaymentData.METHOD"];
    }
    function staticSet_METHOD(value) {
        ::jstatic["PaymentData.METHOD"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (!("PaymentData.ID" in ::jstatic)) {
            ::jstatic["PaymentData.ID"] <- null;
            ::jstatic["PaymentData.ID"] <- "PAYMENT_ID";
        }
        return ::jstatic["PaymentData.ID"];
    }
    function staticSet_ID(value) {
        ::jstatic["PaymentData.ID"] <- value;
        return value;
    };
    function staticGet_NUMBER() {
        if (!("PaymentData.NUMBER" in ::jstatic)) {
            ::jstatic["PaymentData.NUMBER"] <- null;
            ::jstatic["PaymentData.NUMBER"] <- "PAYMENT_NUMBER";
        }
        return ::jstatic["PaymentData.NUMBER"];
    }
    function staticSet_NUMBER(value) {
        ::jstatic["PaymentData.NUMBER"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("PaymentData.NAME" in ::jstatic)) {
            ::jstatic["PaymentData.NAME"] <- null;
            ::jstatic["PaymentData.NAME"] <- "PAYMENT_NAME";
        }
        return ::jstatic["PaymentData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["PaymentData.NAME"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("PaymentData.TYPE" in ::jstatic)) {
            ::jstatic["PaymentData.TYPE"] <- null;
            ::jstatic["PaymentData.TYPE"] <- "PAYMENT_TYPE";
        }
        return ::jstatic["PaymentData.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["PaymentData.TYPE"] <- value;
        return value;
    };
    function staticGet_EXPIRATION() {
        if (!("PaymentData.EXPIRATION" in ::jstatic)) {
            ::jstatic["PaymentData.EXPIRATION"] <- null;
            ::jstatic["PaymentData.EXPIRATION"] <- "PAYMENT_EXPIRATION";
        }
        return ::jstatic["PaymentData.EXPIRATION"];
    }
    function staticSet_EXPIRATION(value) {
        ::jstatic["PaymentData.EXPIRATION"] <- value;
        return value;
    };
    function staticGet_TENDERTYPE() {
        if (!("PaymentData.TENDERTYPE" in ::jstatic)) {
            ::jstatic["PaymentData.TENDERTYPE"] <- null;
            ::jstatic["PaymentData.TENDERTYPE"] <- "PAYMENT_TENDERTYPE";
        }
        return ::jstatic["PaymentData.TENDERTYPE"];
    }
    function staticSet_TENDERTYPE(value) {
        ::jstatic["PaymentData.TENDERTYPE"] <- value;
        return value;
    };
    function staticGet_TRANSACTIONTYPE() {
        if (!("PaymentData.TRANSACTIONTYPE" in ::jstatic)) {
            ::jstatic["PaymentData.TRANSACTIONTYPE"] <- null;
            ::jstatic["PaymentData.TRANSACTIONTYPE"] <- "PAYMENT_TRANSACTIONTYPE";
        }
        return ::jstatic["PaymentData.TRANSACTIONTYPE"];
    }
    function staticSet_TRANSACTIONTYPE(value) {
        ::jstatic["PaymentData.TRANSACTIONTYPE"] <- value;
        return value;
    };
    function staticGet_ABA() {
        if (!("PaymentData.ABA" in ::jstatic)) {
            ::jstatic["PaymentData.ABA"] <- null;
            ::jstatic["PaymentData.ABA"] <- "PAYMENT_ABA";
        }
        return ::jstatic["PaymentData.ABA"];
    }
    function staticSet_ABA(value) {
        ::jstatic["PaymentData.ABA"] <- value;
        return value;
    };
    function staticGet_ACCOUNT() {
        if (!("PaymentData.ACCOUNT" in ::jstatic)) {
            ::jstatic["PaymentData.ACCOUNT"] <- null;
            ::jstatic["PaymentData.ACCOUNT"] <- "PAYMENT_ACCOUNT";
        }
        return ::jstatic["PaymentData.ACCOUNT"];
    }
    function staticSet_ACCOUNT(value) {
        ::jstatic["PaymentData.ACCOUNT"] <- value;
        return value;
    };
    function staticGet_ACCOUNTTYPE() {
        if (!("PaymentData.ACCOUNTTYPE" in ::jstatic)) {
            ::jstatic["PaymentData.ACCOUNTTYPE"] <- null;
            ::jstatic["PaymentData.ACCOUNTTYPE"] <- "PAYMENT_ACCOUNTTYPE";
        }
        return ::jstatic["PaymentData.ACCOUNTTYPE"];
    }
    function staticSet_ACCOUNTTYPE(value) {
        ::jstatic["PaymentData.ACCOUNTTYPE"] <- value;
        return value;
    };
    function staticGet_AUTHORIZATIONCODE() {
        if (!("PaymentData.AUTHORIZATIONCODE" in ::jstatic)) {
            ::jstatic["PaymentData.AUTHORIZATIONCODE"] <- null;
            ::jstatic["PaymentData.AUTHORIZATIONCODE"] <- "PAYMENT_AUTHORIZATIONCODE";
        }
        return ::jstatic["PaymentData.AUTHORIZATIONCODE"];
    }
    function staticSet_AUTHORIZATIONCODE(value) {
        ::jstatic["PaymentData.AUTHORIZATIONCODE"] <- value;
        return value;
    };
    function staticGet_CHECKNUMBER() {
        if (!("PaymentData.CHECKNUMBER" in ::jstatic)) {
            ::jstatic["PaymentData.CHECKNUMBER"] <- null;
            ::jstatic["PaymentData.CHECKNUMBER"] <- "PAYMENT_CHECKNUMBER";
        }
        return ::jstatic["PaymentData.CHECKNUMBER"];
    }
    function staticSet_CHECKNUMBER(value) {
        ::jstatic["PaymentData.CHECKNUMBER"] <- value;
        return value;
    };
    function staticGet_CHECKTYPE() {
        if (!("PaymentData.CHECKTYPE" in ::jstatic)) {
            ::jstatic["PaymentData.CHECKTYPE"] <- null;
            ::jstatic["PaymentData.CHECKTYPE"] <- "PAYMENT_CHECKTYPE";
        }
        return ::jstatic["PaymentData.CHECKTYPE"];
    }
    function staticSet_CHECKTYPE(value) {
        ::jstatic["PaymentData.CHECKTYPE"] <- value;
        return value;
    };
    function staticGet_DRIVERSLICENSE() {
        if (!("PaymentData.DRIVERSLICENSE" in ::jstatic)) {
            ::jstatic["PaymentData.DRIVERSLICENSE"] <- null;
            ::jstatic["PaymentData.DRIVERSLICENSE"] <- "PAYMENT_DRIVERSLICENSE";
        }
        return ::jstatic["PaymentData.DRIVERSLICENSE"];
    }
    function staticSet_DRIVERSLICENSE(value) {
        ::jstatic["PaymentData.DRIVERSLICENSE"] <- value;
        return value;
    };
    function staticGet_MAGNETICINKCHECKREADER() {
        if (!("PaymentData.MAGNETICINKCHECKREADER" in ::jstatic)) {
            ::jstatic["PaymentData.MAGNETICINKCHECKREADER"] <- null;
            ::jstatic["PaymentData.MAGNETICINKCHECKREADER"] <- "PAYMENT_MAGNETICINKCHECKREADER";
        }
        return ::jstatic["PaymentData.MAGNETICINKCHECKREADER"];
    }
    function staticSet_MAGNETICINKCHECKREADER(value) {
        ::jstatic["PaymentData.MAGNETICINKCHECKREADER"] <- value;
        return value;
    };
}


