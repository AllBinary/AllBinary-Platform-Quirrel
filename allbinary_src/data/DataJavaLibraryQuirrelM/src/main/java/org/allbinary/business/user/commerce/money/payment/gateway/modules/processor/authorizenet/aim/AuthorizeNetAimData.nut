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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim

::AuthorizeNetAimData <- class(::JObject) {
    static jclassname = "AuthorizeNetAimData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim";
    static jinterfaces = " ";

    function initFields_AuthorizeNetAimData() {
    }
    function staticGet_X_DELIM_DATA() {
        if (!("AuthorizeNetAimData.X_DELIM_DATA" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_DELIM_DATA"] <- null;
            ::jstatic["AuthorizeNetAimData.X_DELIM_DATA"] <- "x_delim_data";
        }
        return ::jstatic["AuthorizeNetAimData.X_DELIM_DATA"];
    }
    function staticSet_X_DELIM_DATA(value) {
        ::jstatic["AuthorizeNetAimData.X_DELIM_DATA"] <- value;
        return value;
    };
    function staticGet_X_DELIM_CHAR() {
        if (!("AuthorizeNetAimData.X_DELIM_CHAR" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_DELIM_CHAR"] <- null;
            ::jstatic["AuthorizeNetAimData.X_DELIM_CHAR"] <- "x_delim_char";
        }
        return ::jstatic["AuthorizeNetAimData.X_DELIM_CHAR"];
    }
    function staticSet_X_DELIM_CHAR(value) {
        ::jstatic["AuthorizeNetAimData.X_DELIM_CHAR"] <- value;
        return value;
    };
    function staticGet_X_ENCAP_CHAR() {
        if (!("AuthorizeNetAimData.X_ENCAP_CHAR" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_ENCAP_CHAR"] <- null;
            ::jstatic["AuthorizeNetAimData.X_ENCAP_CHAR"] <- "x_encap_char";
        }
        return ::jstatic["AuthorizeNetAimData.X_ENCAP_CHAR"];
    }
    function staticSet_X_ENCAP_CHAR(value) {
        ::jstatic["AuthorizeNetAimData.X_ENCAP_CHAR"] <- value;
        return value;
    };
    function staticGet_X_AUTHENTICATION_INDICATOR() {
        if (!("AuthorizeNetAimData.X_AUTHENTICATION_INDICATOR" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_AUTHENTICATION_INDICATOR"] <- null;
            ::jstatic["AuthorizeNetAimData.X_AUTHENTICATION_INDICATOR"] <- "x_authentication_indicator";
        }
        return ::jstatic["AuthorizeNetAimData.X_AUTHENTICATION_INDICATOR"];
    }
    function staticSet_X_AUTHENTICATION_INDICATOR(value) {
        ::jstatic["AuthorizeNetAimData.X_AUTHENTICATION_INDICATOR"] <- value;
        return value;
    };
    function staticGet_X_CARDHOLDER_AUTHENTICATION_VALUE() {
        if (!("AuthorizeNetAimData.X_CARDHOLDER_AUTHENTICATION_VALUE" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_CARDHOLDER_AUTHENTICATION_VALUE"] <- null;
            ::jstatic["AuthorizeNetAimData.X_CARDHOLDER_AUTHENTICATION_VALUE"] <- "x_cardholder_authentication_value";
        }
        return ::jstatic["AuthorizeNetAimData.X_CARDHOLDER_AUTHENTICATION_VALUE"];
    }
    function staticSet_X_CARDHOLDER_AUTHENTICATION_VALUE(value) {
        ::jstatic["AuthorizeNetAimData.X_CARDHOLDER_AUTHENTICATION_VALUE"] <- value;
        return value;
    };
    function staticGet_X_DRIVERS_LICENSE_NUM() {
        if (!("AuthorizeNetAimData.X_DRIVERS_LICENSE_NUM" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_NUM"] <- null;
            ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_NUM"] <- "x_drivers_license_num";
        }
        return ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_NUM"];
    }
    function staticSet_X_DRIVERS_LICENSE_NUM(value) {
        ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_NUM"] <- value;
        return value;
    };
    function staticGet_X_DRIVERS_LICENSE_STATE() {
        if (!("AuthorizeNetAimData.X_DRIVERS_LICENSE_STATE" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_STATE"] <- null;
            ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_STATE"] <- "x_drivers_license_state";
        }
        return ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_STATE"];
    }
    function staticSet_X_DRIVERS_LICENSE_STATE(value) {
        ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_STATE"] <- value;
        return value;
    };
    function staticGet_X_DRIVERS_LICENSE_DOB() {
        if (!("AuthorizeNetAimData.X_DRIVERS_LICENSE_DOB" in ::jstatic)) {
            ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_DOB"] <- null;
            ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_DOB"] <- "x_drivers_license_dob";
        }
        return ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_DOB"];
    }
    function staticSet_X_DRIVERS_LICENSE_DOB(value) {
        ::jstatic["AuthorizeNetAimData.X_DRIVERS_LICENSE_DOB"] <- value;
        return value;
    };
    

    function jinit_AuthorizeNetAimData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AuthorizeNetAimData();
        return this;
    }
}


