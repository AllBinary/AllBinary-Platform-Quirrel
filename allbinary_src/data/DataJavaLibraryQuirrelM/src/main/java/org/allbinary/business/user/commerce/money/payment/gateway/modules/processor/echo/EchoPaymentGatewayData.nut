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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo

::EchoPaymentGatewayData <- class(::JObject) {
    static jclassname = "EchoPaymentGatewayData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo";
    static jinterfaces = " ";

    function initFields_EchoPaymentGatewayData() {
    }
    function staticGet_TRANSACTION_TYPE() {
        if (!("EchoPaymentGatewayData.TRANSACTION_TYPE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.TRANSACTION_TYPE"] <- null;
            ::jstatic["EchoPaymentGatewayData.TRANSACTION_TYPE"] <- "transaction_type";
        }
        return ::jstatic["EchoPaymentGatewayData.TRANSACTION_TYPE"];
    }
    function staticSet_TRANSACTION_TYPE(value) {
        ::jstatic["EchoPaymentGatewayData.TRANSACTION_TYPE"] <- value;
        return value;
    };
    function staticGet_MERCHANT_ECHO_ID() {
        if (!("EchoPaymentGatewayData.MERCHANT_ECHO_ID" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.MERCHANT_ECHO_ID"] <- null;
            ::jstatic["EchoPaymentGatewayData.MERCHANT_ECHO_ID"] <- "merchant_echo_id";
        }
        return ::jstatic["EchoPaymentGatewayData.MERCHANT_ECHO_ID"];
    }
    function staticSet_MERCHANT_ECHO_ID(value) {
        ::jstatic["EchoPaymentGatewayData.MERCHANT_ECHO_ID"] <- value;
        return value;
    };
    function staticGet_ORDER_TYPE() {
        if (!("EchoPaymentGatewayData.ORDER_TYPE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ORDER_TYPE"] <- null;
            ::jstatic["EchoPaymentGatewayData.ORDER_TYPE"] <- "order_type";
        }
        return ::jstatic["EchoPaymentGatewayData.ORDER_TYPE"];
    }
    function staticSet_ORDER_TYPE(value) {
        ::jstatic["EchoPaymentGatewayData.ORDER_TYPE"] <- value;
        return value;
    };
    function staticGet_MERCHANT_PIN() {
        if (!("EchoPaymentGatewayData.MERCHANT_PIN" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.MERCHANT_PIN"] <- null;
            ::jstatic["EchoPaymentGatewayData.MERCHANT_PIN"] <- "merchant_pin";
        }
        return ::jstatic["EchoPaymentGatewayData.MERCHANT_PIN"];
    }
    function staticSet_MERCHANT_PIN(value) {
        ::jstatic["EchoPaymentGatewayData.MERCHANT_PIN"] <- value;
        return value;
    };
    function staticGet_ISP_ECHO_ID() {
        if (!("EchoPaymentGatewayData.ISP_ECHO_ID" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ISP_ECHO_ID"] <- null;
            ::jstatic["EchoPaymentGatewayData.ISP_ECHO_ID"] <- "isp_echo_id";
        }
        return ::jstatic["EchoPaymentGatewayData.ISP_ECHO_ID"];
    }
    function staticSet_ISP_ECHO_ID(value) {
        ::jstatic["EchoPaymentGatewayData.ISP_ECHO_ID"] <- value;
        return value;
    };
    function staticGet_ISP_PIN() {
        if (!("EchoPaymentGatewayData.ISP_PIN" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ISP_PIN"] <- null;
            ::jstatic["EchoPaymentGatewayData.ISP_PIN"] <- "isp_pin";
        }
        return ::jstatic["EchoPaymentGatewayData.ISP_PIN"];
    }
    function staticSet_ISP_PIN(value) {
        ::jstatic["EchoPaymentGatewayData.ISP_PIN"] <- value;
        return value;
    };
    function staticGet_BILLING_IP_ADDRESS() {
        if (!("EchoPaymentGatewayData.BILLING_IP_ADDRESS" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_IP_ADDRESS"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_IP_ADDRESS"] <- "billing_ip_address";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_IP_ADDRESS"];
    }
    function staticSet_BILLING_IP_ADDRESS(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_IP_ADDRESS"] <- value;
        return value;
    };
    function staticGet_MERCHANT_EMAIL() {
        if (!("EchoPaymentGatewayData.MERCHANT_EMAIL" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.MERCHANT_EMAIL"] <- null;
            ::jstatic["EchoPaymentGatewayData.MERCHANT_EMAIL"] <- "merchant_email";
        }
        return ::jstatic["EchoPaymentGatewayData.MERCHANT_EMAIL"];
    }
    function staticSet_MERCHANT_EMAIL(value) {
        ::jstatic["EchoPaymentGatewayData.MERCHANT_EMAIL"] <- value;
        return value;
    };
    function staticGet_AUTHORIZATION() {
        if (!("EchoPaymentGatewayData.AUTHORIZATION" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.AUTHORIZATION"] <- null;
            ::jstatic["EchoPaymentGatewayData.AUTHORIZATION"] <- "authorization";
        }
        return ::jstatic["EchoPaymentGatewayData.AUTHORIZATION"];
    }
    function staticSet_AUTHORIZATION(value) {
        ::jstatic["EchoPaymentGatewayData.AUTHORIZATION"] <- value;
        return value;
    };
    function staticGet_BILLING_PREFIX() {
        if (!("EchoPaymentGatewayData.BILLING_PREFIX" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_PREFIX"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_PREFIX"] <- "billing_prefix";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_PREFIX"];
    }
    function staticSet_BILLING_PREFIX(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_PREFIX"] <- value;
        return value;
    };
    function staticGet_BILLING_NAME() {
        if (!("EchoPaymentGatewayData.BILLING_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_NAME"] <- "billing_name";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_NAME"];
    }
    function staticSet_BILLING_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_NAME"] <- value;
        return value;
    };
    function staticGet_BILLING_FIRST_NAME() {
        if (!("EchoPaymentGatewayData.BILLING_FIRST_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_FIRST_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_FIRST_NAME"] <- "billing_first_name";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_FIRST_NAME"];
    }
    function staticSet_BILLING_FIRST_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_FIRST_NAME"] <- value;
        return value;
    };
    function staticGet_BILLING_LAST_NAME() {
        if (!("EchoPaymentGatewayData.BILLING_LAST_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_LAST_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_LAST_NAME"] <- "billing_last_name";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_LAST_NAME"];
    }
    function staticSet_BILLING_LAST_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_LAST_NAME"] <- value;
        return value;
    };
    function staticGet_BILLING_COMPANY_NAME() {
        if (!("EchoPaymentGatewayData.BILLING_COMPANY_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_COMPANY_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_COMPANY_NAME"] <- "billing_company_name";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_COMPANY_NAME"];
    }
    function staticSet_BILLING_COMPANY_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_COMPANY_NAME"] <- value;
        return value;
    };
    function staticGet_BILLING_ADDRESS1() {
        if (!("EchoPaymentGatewayData.BILLING_ADDRESS1" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS1"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS1"] <- "billing_address1";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS1"];
    }
    function staticSet_BILLING_ADDRESS1(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS1"] <- value;
        return value;
    };
    function staticGet_BILLING_ADDRESS2() {
        if (!("EchoPaymentGatewayData.BILLING_ADDRESS2" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS2"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS2"] <- "billing_address2";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS2"];
    }
    function staticSet_BILLING_ADDRESS2(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_ADDRESS2"] <- value;
        return value;
    };
    function staticGet_BILLING_CITY() {
        if (!("EchoPaymentGatewayData.BILLING_CITY" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_CITY"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_CITY"] <- "billing_city";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_CITY"];
    }
    function staticSet_BILLING_CITY(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_CITY"] <- value;
        return value;
    };
    function staticGet_BILLING_STATE() {
        if (!("EchoPaymentGatewayData.BILLING_STATE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_STATE"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_STATE"] <- "billing_state";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_STATE"];
    }
    function staticSet_BILLING_STATE(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_STATE"] <- value;
        return value;
    };
    function staticGet_BILLING_ZIP() {
        if (!("EchoPaymentGatewayData.BILLING_ZIP" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_ZIP"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_ZIP"] <- "billing_zip";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_ZIP"];
    }
    function staticSet_BILLING_ZIP(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_ZIP"] <- value;
        return value;
    };
    function staticGet_BILLING_COUNTRY() {
        if (!("EchoPaymentGatewayData.BILLING_COUNTRY" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_COUNTRY"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_COUNTRY"] <- "billing_country";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_COUNTRY"];
    }
    function staticSet_BILLING_COUNTRY(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_COUNTRY"] <- value;
        return value;
    };
    function staticGet_BILLING_PHONE() {
        if (!("EchoPaymentGatewayData.BILLING_PHONE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_PHONE"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_PHONE"] <- "billing_phone";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_PHONE"];
    }
    function staticSet_BILLING_PHONE(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_PHONE"] <- value;
        return value;
    };
    function staticGet_BILLING_FAX() {
        if (!("EchoPaymentGatewayData.BILLING_FAX" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_FAX"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_FAX"] <- "billing_fax";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_FAX"];
    }
    function staticSet_BILLING_FAX(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_FAX"] <- value;
        return value;
    };
    function staticGet_BILLING_EMAIL() {
        if (!("EchoPaymentGatewayData.BILLING_EMAIL" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.BILLING_EMAIL"] <- null;
            ::jstatic["EchoPaymentGatewayData.BILLING_EMAIL"] <- "billing_email";
        }
        return ::jstatic["EchoPaymentGatewayData.BILLING_EMAIL"];
    }
    function staticSet_BILLING_EMAIL(value) {
        ::jstatic["EchoPaymentGatewayData.BILLING_EMAIL"] <- value;
        return value;
    };
    function staticGet_CC_NUMBER() {
        if (!("EchoPaymentGatewayData.CC_NUMBER" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.CC_NUMBER"] <- null;
            ::jstatic["EchoPaymentGatewayData.CC_NUMBER"] <- "cc_number";
        }
        return ::jstatic["EchoPaymentGatewayData.CC_NUMBER"];
    }
    function staticSet_CC_NUMBER(value) {
        ::jstatic["EchoPaymentGatewayData.CC_NUMBER"] <- value;
        return value;
    };
    function staticGet_CCEXP_MONTH() {
        if (!("EchoPaymentGatewayData.CCEXP_MONTH" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.CCEXP_MONTH"] <- null;
            ::jstatic["EchoPaymentGatewayData.CCEXP_MONTH"] <- "ccexp_month";
        }
        return ::jstatic["EchoPaymentGatewayData.CCEXP_MONTH"];
    }
    function staticSet_CCEXP_MONTH(value) {
        ::jstatic["EchoPaymentGatewayData.CCEXP_MONTH"] <- value;
        return value;
    };
    function staticGet_CCEXP_YEAR() {
        if (!("EchoPaymentGatewayData.CCEXP_YEAR" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.CCEXP_YEAR"] <- null;
            ::jstatic["EchoPaymentGatewayData.CCEXP_YEAR"] <- "ccexp_year";
        }
        return ::jstatic["EchoPaymentGatewayData.CCEXP_YEAR"];
    }
    function staticSet_CCEXP_YEAR(value) {
        ::jstatic["EchoPaymentGatewayData.CCEXP_YEAR"] <- value;
        return value;
    };
    function staticGet_CNP_RECURRING() {
        if (!("EchoPaymentGatewayData.CNP_RECURRING" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.CNP_RECURRING"] <- null;
            ::jstatic["EchoPaymentGatewayData.CNP_RECURRING"] <- "cnp_recurring";
        }
        return ::jstatic["EchoPaymentGatewayData.CNP_RECURRING"];
    }
    function staticSet_CNP_RECURRING(value) {
        ::jstatic["EchoPaymentGatewayData.CNP_RECURRING"] <- value;
        return value;
    };
    function staticGet_cnp_security() {
        if (!("EchoPaymentGatewayData.cnp_security" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.cnp_security"] <- null;
            ::jstatic["EchoPaymentGatewayData.cnp_security"] <- "cnp_security";
        }
        return ::jstatic["EchoPaymentGatewayData.cnp_security"];
    }
    function staticSet_cnp_security(value) {
        ::jstatic["EchoPaymentGatewayData.cnp_security"] <- value;
        return value;
    };
    function staticGet_COUNTER() {
        if (!("EchoPaymentGatewayData.COUNTER" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.COUNTER"] <- null;
            ::jstatic["EchoPaymentGatewayData.COUNTER"] <- "counter";
        }
        return ::jstatic["EchoPaymentGatewayData.COUNTER"];
    }
    function staticSet_COUNTER(value) {
        ::jstatic["EchoPaymentGatewayData.COUNTER"] <- value;
        return value;
    };
    function staticGet_DEBUG() {
        if (!("EchoPaymentGatewayData.DEBUG" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.DEBUG"] <- null;
            ::jstatic["EchoPaymentGatewayData.DEBUG"] <- "debug";
        }
        return ::jstatic["EchoPaymentGatewayData.DEBUG"];
    }
    function staticSet_DEBUG(value) {
        ::jstatic["EchoPaymentGatewayData.DEBUG"] <- value;
        return value;
    };
    function staticGet_EC_ACCOUNT() {
        if (!("EchoPaymentGatewayData.EC_ACCOUNT" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT"] <- "ec_account";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT"];
    }
    function staticSet_EC_ACCOUNT(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT"] <- value;
        return value;
    };
    function staticGet_EC_ACCOUNT_TYPE() {
        if (!("EchoPaymentGatewayData.EC_ACCOUNT_TYPE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT_TYPE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT_TYPE"] <- "ec_account_type";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT_TYPE"];
    }
    function staticSet_EC_ACCOUNT_TYPE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ACCOUNT_TYPE"] <- value;
        return value;
    };
    function staticGet_EC_ADDRESS1() {
        if (!("EchoPaymentGatewayData.EC_ADDRESS1" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ADDRESS1"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ADDRESS1"] <- "ec_address1";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ADDRESS1"];
    }
    function staticSet_EC_ADDRESS1(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ADDRESS1"] <- value;
        return value;
    };
    function staticGet_EC_ADDRESS2() {
        if (!("EchoPaymentGatewayData.EC_ADDRESS2" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ADDRESS2"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ADDRESS2"] <- "ec_address2";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ADDRESS2"];
    }
    function staticSet_EC_ADDRESS2(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ADDRESS2"] <- value;
        return value;
    };
    function staticGet_EC_BANK_NAME() {
        if (!("EchoPaymentGatewayData.EC_BANK_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_BANK_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_BANK_NAME"] <- "ec_bank_name";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_BANK_NAME"];
    }
    function staticSet_EC_BANK_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.EC_BANK_NAME"] <- value;
        return value;
    };
    function staticGet_EC_CITY() {
        if (!("EchoPaymentGatewayData.EC_CITY" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_CITY"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_CITY"] <- "ec_city";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_CITY"];
    }
    function staticSet_EC_CITY(value) {
        ::jstatic["EchoPaymentGatewayData.EC_CITY"] <- value;
        return value;
    };
    function staticGet_EC_EMAIL() {
        if (!("EchoPaymentGatewayData.EC_EMAIL" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_EMAIL"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_EMAIL"] <- "ec_email";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_EMAIL"];
    }
    function staticSet_EC_EMAIL(value) {
        ::jstatic["EchoPaymentGatewayData.EC_EMAIL"] <- value;
        return value;
    };
    function staticGet_EC_FIRST_NAME() {
        if (!("EchoPaymentGatewayData.EC_FIRST_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_FIRST_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_FIRST_NAME"] <- "ec_first_name";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_FIRST_NAME"];
    }
    function staticSet_EC_FIRST_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.EC_FIRST_NAME"] <- value;
        return value;
    };
    function staticGet_EC_ID_COUNTRY() {
        if (!("EchoPaymentGatewayData.EC_ID_COUNTRY" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ID_COUNTRY"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ID_COUNTRY"] <- "ec_id_country";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ID_COUNTRY"];
    }
    function staticSet_EC_ID_COUNTRY(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ID_COUNTRY"] <- value;
        return value;
    };
    function staticGet_EC_ID_EXP_MM() {
        if (!("EchoPaymentGatewayData.EC_ID_EXP_MM" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_MM"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_MM"] <- "ec_id_exp_mm";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_MM"];
    }
    function staticSet_EC_ID_EXP_MM(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_MM"] <- value;
        return value;
    };
    function staticGet_EC_ID_EXP_DD() {
        if (!("EchoPaymentGatewayData.EC_ID_EXP_DD" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_DD"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_DD"] <- "ec_id_exp_dd";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_DD"];
    }
    function staticSet_EC_ID_EXP_DD(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_DD"] <- value;
        return value;
    };
    function staticGet_EC_ID_EXP_YY() {
        if (!("EchoPaymentGatewayData.EC_ID_EXP_YY" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_YY"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_YY"] <- "ec_id_exp_yy";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_YY"];
    }
    function staticSet_EC_ID_EXP_YY(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ID_EXP_YY"] <- value;
        return value;
    };
    function staticGet_EC_ID_NUMBER() {
        if (!("EchoPaymentGatewayData.EC_ID_NUMBER" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ID_NUMBER"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ID_NUMBER"] <- "ec_id_number";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ID_NUMBER"];
    }
    function staticSet_EC_ID_NUMBER(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ID_NUMBER"] <- value;
        return value;
    };
    function staticGet_EC_ID_STATE() {
        if (!("EchoPaymentGatewayData.EC_ID_STATE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ID_STATE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ID_STATE"] <- "ec_id_state";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ID_STATE"];
    }
    function staticSet_EC_ID_STATE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ID_STATE"] <- value;
        return value;
    };
    function staticGet_EC_ID_TYPE() {
        if (!("EchoPaymentGatewayData.EC_ID_TYPE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ID_TYPE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ID_TYPE"] <- "ec_id_type";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ID_TYPE"];
    }
    function staticSet_EC_ID_TYPE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ID_TYPE"] <- value;
        return value;
    };
    function staticGet_EC_LAST_NAME() {
        if (!("EchoPaymentGatewayData.EC_LAST_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_LAST_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_LAST_NAME"] <- "ec_last_name";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_LAST_NAME"];
    }
    function staticSet_EC_LAST_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.EC_LAST_NAME"] <- value;
        return value;
    };
    function staticGet_EC_BUSINESS_NAME() {
        if (!("EchoPaymentGatewayData.EC_BUSINESS_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_BUSINESS_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_BUSINESS_NAME"] <- "ec_BUSINESS_NAME";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_BUSINESS_NAME"];
    }
    function staticSet_EC_BUSINESS_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.EC_BUSINESS_NAME"] <- value;
        return value;
    };
    function staticGet_EC_LICENSE_NUMBER() {
        if (!("EchoPaymentGatewayData.EC_LICENSE_NUMBER" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_LICENSE_NUMBER"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_LICENSE_NUMBER"] <- "ec_LICENSE_NUMBER";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_LICENSE_NUMBER"];
    }
    function staticSet_EC_LICENSE_NUMBER(value) {
        ::jstatic["EchoPaymentGatewayData.EC_LICENSE_NUMBER"] <- value;
        return value;
    };
    function staticGet_EC_LICENSE_STATE() {
        if (!("EchoPaymentGatewayData.EC_LICENSE_STATE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_LICENSE_STATE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_LICENSE_STATE"] <- "ec_LICENSE_STATE";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_LICENSE_STATE"];
    }
    function staticSet_EC_LICENSE_STATE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_LICENSE_STATE"] <- value;
        return value;
    };
    function staticGet_EC_MERCHANT_REF() {
        if (!("EchoPaymentGatewayData.EC_MERCHANT_REF" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_MERCHANT_REF"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_MERCHANT_REF"] <- "ec_MERCHANT_REF";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_MERCHANT_REF"];
    }
    function staticSet_EC_MERCHANT_REF(value) {
        ::jstatic["EchoPaymentGatewayData.EC_MERCHANT_REF"] <- value;
        return value;
    };
    function staticGet_EC_NBDS_CODE() {
        if (!("EchoPaymentGatewayData.EC_NBDS_CODE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_NBDS_CODE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_NBDS_CODE"] <- "ec_NBDS_CODE";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_NBDS_CODE"];
    }
    function staticSet_EC_NBDS_CODE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_NBDS_CODE"] <- value;
        return value;
    };
    function staticGet_EC_OTHER_NAME() {
        if (!("EchoPaymentGatewayData.EC_OTHER_NAME" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_OTHER_NAME"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_OTHER_NAME"] <- "ec_other_name";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_OTHER_NAME"];
    }
    function staticSet_EC_OTHER_NAME(value) {
        ::jstatic["EchoPaymentGatewayData.EC_OTHER_NAME"] <- value;
        return value;
    };
    function staticGet_EC_PAYEE() {
        if (!("EchoPaymentGatewayData.EC_PAYEE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_PAYEE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_PAYEE"] <- "ec_payee";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_PAYEE"];
    }
    function staticSet_EC_PAYEE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_PAYEE"] <- value;
        return value;
    };
    function staticGet_EC_PAYMENT_TYPE() {
        if (!("EchoPaymentGatewayData.EC_PAYMENT_TYPE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_PAYMENT_TYPE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_PAYMENT_TYPE"] <- "ec_payment_type";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_PAYMENT_TYPE"];
    }
    function staticSet_EC_PAYMENT_TYPE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_PAYMENT_TYPE"] <- value;
        return value;
    };
    function staticGet_EC_RT() {
        if (!("EchoPaymentGatewayData.EC_RT" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_RT"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_RT"] <- "ec_rt";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_RT"];
    }
    function staticSet_EC_RT(value) {
        ::jstatic["EchoPaymentGatewayData.EC_RT"] <- value;
        return value;
    };
    function staticGet_EC_SERIAL_NUMBER() {
        if (!("EchoPaymentGatewayData.EC_SERIAL_NUMBER" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_SERIAL_NUMBER"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_SERIAL_NUMBER"] <- "ec_serial_number";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_SERIAL_NUMBER"];
    }
    function staticSet_EC_SERIAL_NUMBER(value) {
        ::jstatic["EchoPaymentGatewayData.EC_SERIAL_NUMBER"] <- value;
        return value;
    };
    function staticGet_EC_STATE() {
        if (!("EchoPaymentGatewayData.EC_STATE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_STATE"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_STATE"] <- "ec_state";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_STATE"];
    }
    function staticSet_EC_STATE(value) {
        ::jstatic["EchoPaymentGatewayData.EC_STATE"] <- value;
        return value;
    };
    function staticGet_EC_TRANSACTION_DT() {
        if (!("EchoPaymentGatewayData.EC_TRANSACTION_DT" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_TRANSACTION_DT"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_TRANSACTION_DT"] <- "ec_transaction_dt";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_TRANSACTION_DT"];
    }
    function staticSet_EC_TRANSACTION_DT(value) {
        ::jstatic["EchoPaymentGatewayData.EC_TRANSACTION_DT"] <- value;
        return value;
    };
    function staticGet_EC_ZIP() {
        if (!("EchoPaymentGatewayData.EC_ZIP" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.EC_ZIP"] <- null;
            ::jstatic["EchoPaymentGatewayData.EC_ZIP"] <- "ec_zip";
        }
        return ::jstatic["EchoPaymentGatewayData.EC_ZIP"];
    }
    function staticSet_EC_ZIP(value) {
        ::jstatic["EchoPaymentGatewayData.EC_ZIP"] <- value;
        return value;
    };
    function staticGet_GRAND_TOTAL() {
        if (!("EchoPaymentGatewayData.GRAND_TOTAL" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.GRAND_TOTAL"] <- null;
            ::jstatic["EchoPaymentGatewayData.GRAND_TOTAL"] <- "grand_total";
        }
        return ::jstatic["EchoPaymentGatewayData.GRAND_TOTAL"];
    }
    function staticSet_GRAND_TOTAL(value) {
        ::jstatic["EchoPaymentGatewayData.GRAND_TOTAL"] <- value;
        return value;
    };
    function staticGet_MERCHANT_TRACE_NBR() {
        if (!("EchoPaymentGatewayData.MERCHANT_TRACE_NBR" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.MERCHANT_TRACE_NBR"] <- null;
            ::jstatic["EchoPaymentGatewayData.MERCHANT_TRACE_NBR"] <- "merchant_trace_nbr";
        }
        return ::jstatic["EchoPaymentGatewayData.MERCHANT_TRACE_NBR"];
    }
    function staticSet_MERCHANT_TRACE_NBR(value) {
        ::jstatic["EchoPaymentGatewayData.MERCHANT_TRACE_NBR"] <- value;
        return value;
    };
    function staticGet_ORDER_NUMBER() {
        if (!("EchoPaymentGatewayData.ORDER_NUMBER" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ORDER_NUMBER"] <- null;
            ::jstatic["EchoPaymentGatewayData.ORDER_NUMBER"] <- "order_number";
        }
        return ::jstatic["EchoPaymentGatewayData.ORDER_NUMBER"];
    }
    function staticSet_ORDER_NUMBER(value) {
        ::jstatic["EchoPaymentGatewayData.ORDER_NUMBER"] <- value;
        return value;
    };
    function staticGet_ORIGINAL_AMOUNT() {
        if (!("EchoPaymentGatewayData.ORIGINAL_AMOUNT" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_AMOUNT"] <- null;
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_AMOUNT"] <- "original_amount";
        }
        return ::jstatic["EchoPaymentGatewayData.ORIGINAL_AMOUNT"];
    }
    function staticSet_ORIGINAL_AMOUNT(value) {
        ::jstatic["EchoPaymentGatewayData.ORIGINAL_AMOUNT"] <- value;
        return value;
    };
    function staticGet_ORIGINAL_TRANDATE_MM() {
        if (!("EchoPaymentGatewayData.ORIGINAL_TRANDATE_MM" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_MM"] <- null;
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_MM"] <- "original_trandate_mm";
        }
        return ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_MM"];
    }
    function staticSet_ORIGINAL_TRANDATE_MM(value) {
        ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_MM"] <- value;
        return value;
    };
    function staticGet_ORIGINAL_TRANDATE_DD() {
        if (!("EchoPaymentGatewayData.ORIGINAL_TRANDATE_DD" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_DD"] <- null;
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_DD"] <- "original_trandate_dd";
        }
        return ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_DD"];
    }
    function staticSet_ORIGINAL_TRANDATE_DD(value) {
        ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_DD"] <- value;
        return value;
    };
    function staticGet_ORIGINAL_TRANDATE_YYYY() {
        if (!("EchoPaymentGatewayData.ORIGINAL_TRANDATE_YYYY" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_YYYY"] <- null;
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_YYYY"] <- "original_trandate_yyyy";
        }
        return ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_YYYY"];
    }
    function staticSet_ORIGINAL_TRANDATE_YYYY(value) {
        ::jstatic["EchoPaymentGatewayData.ORIGINAL_TRANDATE_YYYY"] <- value;
        return value;
    };
    function staticGet_ORIGINAL_REFERENCE() {
        if (!("EchoPaymentGatewayData.ORIGINAL_REFERENCE" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_REFERENCE"] <- null;
            ::jstatic["EchoPaymentGatewayData.ORIGINAL_REFERENCE"] <- "original_reference";
        }
        return ::jstatic["EchoPaymentGatewayData.ORIGINAL_REFERENCE"];
    }
    function staticSet_ORIGINAL_REFERENCE(value) {
        ::jstatic["EchoPaymentGatewayData.ORIGINAL_REFERENCE"] <- value;
        return value;
    };
    function staticGet_PRODUCT_DESCRIPTION() {
        if (!("EchoPaymentGatewayData.PRODUCT_DESCRIPTION" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.PRODUCT_DESCRIPTION"] <- null;
            ::jstatic["EchoPaymentGatewayData.PRODUCT_DESCRIPTION"] <- "product_description";
        }
        return ::jstatic["EchoPaymentGatewayData.PRODUCT_DESCRIPTION"];
    }
    function staticSet_PRODUCT_DESCRIPTION(value) {
        ::jstatic["EchoPaymentGatewayData.PRODUCT_DESCRIPTION"] <- value;
        return value;
    };
    function staticGet_PURCHASE_ORDER_NUMBER() {
        if (!("EchoPaymentGatewayData.PURCHASE_ORDER_NUMBER" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.PURCHASE_ORDER_NUMBER"] <- null;
            ::jstatic["EchoPaymentGatewayData.PURCHASE_ORDER_NUMBER"] <- "purchase_order_number";
        }
        return ::jstatic["EchoPaymentGatewayData.PURCHASE_ORDER_NUMBER"];
    }
    function staticSet_PURCHASE_ORDER_NUMBER(value) {
        ::jstatic["EchoPaymentGatewayData.PURCHASE_ORDER_NUMBER"] <- value;
        return value;
    };
    function staticGet_SALES_TAX() {
        if (!("EchoPaymentGatewayData.SALES_TAX" in ::jstatic)) {
            ::jstatic["EchoPaymentGatewayData.SALES_TAX"] <- null;
            ::jstatic["EchoPaymentGatewayData.SALES_TAX"] <- "sales_tax";
        }
        return ::jstatic["EchoPaymentGatewayData.SALES_TAX"];
    }
    function staticSet_SALES_TAX(value) {
        ::jstatic["EchoPaymentGatewayData.SALES_TAX"] <- value;
        return value;
    };
    

    function jinit_EchoPaymentGatewayData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EchoPaymentGatewayData();
        return this;
    }
}


