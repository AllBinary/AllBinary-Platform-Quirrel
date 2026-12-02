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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet

::AuthorizeNetData <- class(::JObject) {
    static jclassname = "AuthorizeNetData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet";
    static jinterfaces = " ";

    function initFields_AuthorizeNetData() {
    }
    function staticGet_X_LOGIN() {
        if (!("AuthorizeNetData.X_LOGIN" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_LOGIN"] <- null;
            ::jstatic["AuthorizeNetData.X_LOGIN"] <- "x_login";
        }
        return ::jstatic["AuthorizeNetData.X_LOGIN"];
    }
    function staticSet_X_LOGIN(value) {
        ::jstatic["AuthorizeNetData.X_LOGIN"] <- value;
        return value;
    };
    function staticGet_X_TRAN_KEY() {
        if (!("AuthorizeNetData.X_TRAN_KEY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_TRAN_KEY"] <- null;
            ::jstatic["AuthorizeNetData.X_TRAN_KEY"] <- "x_tran_key";
        }
        return ::jstatic["AuthorizeNetData.X_TRAN_KEY"];
    }
    function staticSet_X_TRAN_KEY(value) {
        ::jstatic["AuthorizeNetData.X_TRAN_KEY"] <- value;
        return value;
    };
    function staticGet_X_VERSION() {
        if (!("AuthorizeNetData.X_VERSION" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_VERSION"] <- null;
            ::jstatic["AuthorizeNetData.X_VERSION"] <- "x_version";
        }
        return ::jstatic["AuthorizeNetData.X_VERSION"];
    }
    function staticSet_X_VERSION(value) {
        ::jstatic["AuthorizeNetData.X_VERSION"] <- value;
        return value;
    };
    function staticGet_X_TEST_REQUEST() {
        if (!("AuthorizeNetData.X_TEST_REQUEST" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_TEST_REQUEST"] <- null;
            ::jstatic["AuthorizeNetData.X_TEST_REQUEST"] <- "x_test_request";
        }
        return ::jstatic["AuthorizeNetData.X_TEST_REQUEST"];
    }
    function staticSet_X_TEST_REQUEST(value) {
        ::jstatic["AuthorizeNetData.X_TEST_REQUEST"] <- value;
        return value;
    };
    function staticGet_X_RELAY_RESPONSE() {
        if (!("AuthorizeNetData.X_RELAY_RESPONSE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_RELAY_RESPONSE"] <- null;
            ::jstatic["AuthorizeNetData.X_RELAY_RESPONSE"] <- "x_relay_response";
        }
        return ::jstatic["AuthorizeNetData.X_RELAY_RESPONSE"];
    }
    function staticSet_X_RELAY_RESPONSE(value) {
        ::jstatic["AuthorizeNetData.X_RELAY_RESPONSE"] <- value;
        return value;
    };
    function staticGet_X_DUPLICATE_WINDOW() {
        if (!("AuthorizeNetData.X_DUPLICATE_WINDOW" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_DUPLICATE_WINDOW"] <- null;
            ::jstatic["AuthorizeNetData.X_DUPLICATE_WINDOW"] <- "x_duplicate_window";
        }
        return ::jstatic["AuthorizeNetData.X_DUPLICATE_WINDOW"];
    }
    function staticSet_X_DUPLICATE_WINDOW(value) {
        ::jstatic["AuthorizeNetData.X_DUPLICATE_WINDOW"] <- value;
        return value;
    };
    function staticGet_X_FIRST_NAME() {
        if (!("AuthorizeNetData.X_FIRST_NAME" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_FIRST_NAME"] <- null;
            ::jstatic["AuthorizeNetData.X_FIRST_NAME"] <- "x_first_name";
        }
        return ::jstatic["AuthorizeNetData.X_FIRST_NAME"];
    }
    function staticSet_X_FIRST_NAME(value) {
        ::jstatic["AuthorizeNetData.X_FIRST_NAME"] <- value;
        return value;
    };
    function staticGet_X_LAST_NAME() {
        if (!("AuthorizeNetData.X_LAST_NAME" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_LAST_NAME"] <- null;
            ::jstatic["AuthorizeNetData.X_LAST_NAME"] <- "x_last_name";
        }
        return ::jstatic["AuthorizeNetData.X_LAST_NAME"];
    }
    function staticSet_X_LAST_NAME(value) {
        ::jstatic["AuthorizeNetData.X_LAST_NAME"] <- value;
        return value;
    };
    function staticGet_X_COMPANY() {
        if (!("AuthorizeNetData.X_COMPANY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_COMPANY"] <- null;
            ::jstatic["AuthorizeNetData.X_COMPANY"] <- "x_company";
        }
        return ::jstatic["AuthorizeNetData.X_COMPANY"];
    }
    function staticSet_X_COMPANY(value) {
        ::jstatic["AuthorizeNetData.X_COMPANY"] <- value;
        return value;
    };
    function staticGet_X_ADDRESS() {
        if (!("AuthorizeNetData.X_ADDRESS" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_ADDRESS"] <- null;
            ::jstatic["AuthorizeNetData.X_ADDRESS"] <- "x_address";
        }
        return ::jstatic["AuthorizeNetData.X_ADDRESS"];
    }
    function staticSet_X_ADDRESS(value) {
        ::jstatic["AuthorizeNetData.X_ADDRESS"] <- value;
        return value;
    };
    function staticGet_X_CITY() {
        if (!("AuthorizeNetData.X_CITY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_CITY"] <- null;
            ::jstatic["AuthorizeNetData.X_CITY"] <- "x_city";
        }
        return ::jstatic["AuthorizeNetData.X_CITY"];
    }
    function staticSet_X_CITY(value) {
        ::jstatic["AuthorizeNetData.X_CITY"] <- value;
        return value;
    };
    function staticGet_X_STATE() {
        if (!("AuthorizeNetData.X_STATE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_STATE"] <- null;
            ::jstatic["AuthorizeNetData.X_STATE"] <- "x_state";
        }
        return ::jstatic["AuthorizeNetData.X_STATE"];
    }
    function staticSet_X_STATE(value) {
        ::jstatic["AuthorizeNetData.X_STATE"] <- value;
        return value;
    };
    function staticGet_X_ZIP() {
        if (!("AuthorizeNetData.X_ZIP" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_ZIP"] <- null;
            ::jstatic["AuthorizeNetData.X_ZIP"] <- "x_zip";
        }
        return ::jstatic["AuthorizeNetData.X_ZIP"];
    }
    function staticSet_X_ZIP(value) {
        ::jstatic["AuthorizeNetData.X_ZIP"] <- value;
        return value;
    };
    function staticGet_X_COUNTRY() {
        if (!("AuthorizeNetData.X_COUNTRY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_COUNTRY"] <- null;
            ::jstatic["AuthorizeNetData.X_COUNTRY"] <- "x_country";
        }
        return ::jstatic["AuthorizeNetData.X_COUNTRY"];
    }
    function staticSet_X_COUNTRY(value) {
        ::jstatic["AuthorizeNetData.X_COUNTRY"] <- value;
        return value;
    };
    function staticGet_X_PHONE() {
        if (!("AuthorizeNetData.X_PHONE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_PHONE"] <- null;
            ::jstatic["AuthorizeNetData.X_PHONE"] <- "x_phone";
        }
        return ::jstatic["AuthorizeNetData.X_PHONE"];
    }
    function staticSet_X_PHONE(value) {
        ::jstatic["AuthorizeNetData.X_PHONE"] <- value;
        return value;
    };
    function staticGet_X_FAX() {
        if (!("AuthorizeNetData.X_FAX" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_FAX"] <- null;
            ::jstatic["AuthorizeNetData.X_FAX"] <- "x_fax";
        }
        return ::jstatic["AuthorizeNetData.X_FAX"];
    }
    function staticSet_X_FAX(value) {
        ::jstatic["AuthorizeNetData.X_FAX"] <- value;
        return value;
    };
    function staticGet_X_CUST_ID() {
        if (!("AuthorizeNetData.X_CUST_ID" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_CUST_ID"] <- null;
            ::jstatic["AuthorizeNetData.X_CUST_ID"] <- "x_cust_id";
        }
        return ::jstatic["AuthorizeNetData.X_CUST_ID"];
    }
    function staticSet_X_CUST_ID(value) {
        ::jstatic["AuthorizeNetData.X_CUST_ID"] <- value;
        return value;
    };
    function staticGet_X_CUSTOMER_IP() {
        if (!("AuthorizeNetData.X_CUSTOMER_IP" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_CUSTOMER_IP"] <- null;
            ::jstatic["AuthorizeNetData.X_CUSTOMER_IP"] <- "x_customer_ip";
        }
        return ::jstatic["AuthorizeNetData.X_CUSTOMER_IP"];
    }
    function staticSet_X_CUSTOMER_IP(value) {
        ::jstatic["AuthorizeNetData.X_CUSTOMER_IP"] <- value;
        return value;
    };
    function staticGet_X_CUSTOMER_TAX_ID() {
        if (!("AuthorizeNetData.X_CUSTOMER_TAX_ID" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_CUSTOMER_TAX_ID"] <- null;
            ::jstatic["AuthorizeNetData.X_CUSTOMER_TAX_ID"] <- "x_customer_tax_id";
        }
        return ::jstatic["AuthorizeNetData.X_CUSTOMER_TAX_ID"];
    }
    function staticSet_X_CUSTOMER_TAX_ID(value) {
        ::jstatic["AuthorizeNetData.X_CUSTOMER_TAX_ID"] <- value;
        return value;
    };
    function staticGet_X_EMAIL_CUSTOMER() {
        if (!("AuthorizeNetData.X_EMAIL_CUSTOMER" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_EMAIL_CUSTOMER"] <- null;
            ::jstatic["AuthorizeNetData.X_EMAIL_CUSTOMER"] <- "x_email_customer";
        }
        return ::jstatic["AuthorizeNetData.X_EMAIL_CUSTOMER"];
    }
    function staticSet_X_EMAIL_CUSTOMER(value) {
        ::jstatic["AuthorizeNetData.X_EMAIL_CUSTOMER"] <- value;
        return value;
    };
    function staticGet_X_EMAIL() {
        if (!("AuthorizeNetData.X_EMAIL" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_EMAIL"] <- null;
            ::jstatic["AuthorizeNetData.X_EMAIL"] <- "x_email";
        }
        return ::jstatic["AuthorizeNetData.X_EMAIL"];
    }
    function staticSet_X_EMAIL(value) {
        ::jstatic["AuthorizeNetData.X_EMAIL"] <- value;
        return value;
    };
    function staticGet_X_EMAIL_MERCHANT() {
        if (!("AuthorizeNetData.X_EMAIL_MERCHANT" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_EMAIL_MERCHANT"] <- null;
            ::jstatic["AuthorizeNetData.X_EMAIL_MERCHANT"] <- "x_email_merchant";
        }
        return ::jstatic["AuthorizeNetData.X_EMAIL_MERCHANT"];
    }
    function staticSet_X_EMAIL_MERCHANT(value) {
        ::jstatic["AuthorizeNetData.X_EMAIL_MERCHANT"] <- value;
        return value;
    };
    function staticGet_X_INVOICE_NUM() {
        if (!("AuthorizeNetData.X_INVOICE_NUM" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_INVOICE_NUM"] <- null;
            ::jstatic["AuthorizeNetData.X_INVOICE_NUM"] <- "x_invoice_num";
        }
        return ::jstatic["AuthorizeNetData.X_INVOICE_NUM"];
    }
    function staticSet_X_INVOICE_NUM(value) {
        ::jstatic["AuthorizeNetData.X_INVOICE_NUM"] <- value;
        return value;
    };
    function staticGet_X_DESCRIPTION() {
        if (!("AuthorizeNetData.X_DESCRIPTION" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_DESCRIPTION"] <- null;
            ::jstatic["AuthorizeNetData.X_DESCRIPTION"] <- "x_description";
        }
        return ::jstatic["AuthorizeNetData.X_DESCRIPTION"];
    }
    function staticSet_X_DESCRIPTION(value) {
        ::jstatic["AuthorizeNetData.X_DESCRIPTION"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_FIRST_NAME() {
        if (!("AuthorizeNetData.X_SHIP_TO_FIRST_NAME" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_FIRST_NAME"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_FIRST_NAME"] <- "x_ship_to_first_name";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_FIRST_NAME"];
    }
    function staticSet_X_SHIP_TO_FIRST_NAME(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_FIRST_NAME"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_LAST_NAME() {
        if (!("AuthorizeNetData.X_SHIP_TO_LAST_NAME" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_LAST_NAME"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_LAST_NAME"] <- "x_ship_to_last_name";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_LAST_NAME"];
    }
    function staticSet_X_SHIP_TO_LAST_NAME(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_LAST_NAME"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_COMPANY() {
        if (!("AuthorizeNetData.X_SHIP_TO_COMPANY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_COMPANY"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_COMPANY"] <- "x_ship_to_company";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_COMPANY"];
    }
    function staticSet_X_SHIP_TO_COMPANY(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_COMPANY"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_ADDRESS() {
        if (!("AuthorizeNetData.X_SHIP_TO_ADDRESS" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_ADDRESS"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_ADDRESS"] <- "x_ship_to_address";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_ADDRESS"];
    }
    function staticSet_X_SHIP_TO_ADDRESS(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_ADDRESS"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_CITY() {
        if (!("AuthorizeNetData.X_SHIP_TO_CITY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_CITY"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_CITY"] <- "x_ship_to_city";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_CITY"];
    }
    function staticSet_X_SHIP_TO_CITY(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_CITY"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_STATE() {
        if (!("AuthorizeNetData.X_SHIP_TO_STATE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_STATE"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_STATE"] <- "x_ship_to_state";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_STATE"];
    }
    function staticSet_X_SHIP_TO_STATE(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_STATE"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_ZIP() {
        if (!("AuthorizeNetData.X_SHIP_TO_ZIP" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_ZIP"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_ZIP"] <- "x_ship_to_zip";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_ZIP"];
    }
    function staticSet_X_SHIP_TO_ZIP(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_ZIP"] <- value;
        return value;
    };
    function staticGet_X_SHIP_TO_COUNTRY() {
        if (!("AuthorizeNetData.X_SHIP_TO_COUNTRY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_SHIP_TO_COUNTRY"] <- null;
            ::jstatic["AuthorizeNetData.X_SHIP_TO_COUNTRY"] <- "x_ship_to_country";
        }
        return ::jstatic["AuthorizeNetData.X_SHIP_TO_COUNTRY"];
    }
    function staticSet_X_SHIP_TO_COUNTRY(value) {
        ::jstatic["AuthorizeNetData.X_SHIP_TO_COUNTRY"] <- value;
        return value;
    };
    function staticGet_X_AMOUNT() {
        if (!("AuthorizeNetData.X_AMOUNT" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_AMOUNT"] <- null;
            ::jstatic["AuthorizeNetData.X_AMOUNT"] <- "x_amount";
        }
        return ::jstatic["AuthorizeNetData.X_AMOUNT"];
    }
    function staticSet_X_AMOUNT(value) {
        ::jstatic["AuthorizeNetData.X_AMOUNT"] <- value;
        return value;
    };
    function staticGet_X_CURRENCY_CODE() {
        if (!("AuthorizeNetData.X_CURRENCY_CODE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_CURRENCY_CODE"] <- null;
            ::jstatic["AuthorizeNetData.X_CURRENCY_CODE"] <- "x_currency_code";
        }
        return ::jstatic["AuthorizeNetData.X_CURRENCY_CODE"];
    }
    function staticSet_X_CURRENCY_CODE(value) {
        ::jstatic["AuthorizeNetData.X_CURRENCY_CODE"] <- value;
        return value;
    };
    function staticGet_X_METHOD() {
        if (!("AuthorizeNetData.X_METHOD" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_METHOD"] <- null;
            ::jstatic["AuthorizeNetData.X_METHOD"] <- "x_method";
        }
        return ::jstatic["AuthorizeNetData.X_METHOD"];
    }
    function staticSet_X_METHOD(value) {
        ::jstatic["AuthorizeNetData.X_METHOD"] <- value;
        return value;
    };
    function staticGet_X_TYPE() {
        if (!("AuthorizeNetData.X_TYPE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_TYPE"] <- null;
            ::jstatic["AuthorizeNetData.X_TYPE"] <- "x_type";
        }
        return ::jstatic["AuthorizeNetData.X_TYPE"];
    }
    function staticSet_X_TYPE(value) {
        ::jstatic["AuthorizeNetData.X_TYPE"] <- value;
        return value;
    };
    function staticGet_X_RECURRING_BILLING() {
        if (!("AuthorizeNetData.X_RECURRING_BILLING" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_RECURRING_BILLING"] <- null;
            ::jstatic["AuthorizeNetData.X_RECURRING_BILLING"] <- "x_recurring_billing";
        }
        return ::jstatic["AuthorizeNetData.X_RECURRING_BILLING"];
    }
    function staticSet_X_RECURRING_BILLING(value) {
        ::jstatic["AuthorizeNetData.X_RECURRING_BILLING"] <- value;
        return value;
    };
    function staticGet_X_BANK_ABA_CODE() {
        if (!("AuthorizeNetData.X_BANK_ABA_CODE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_BANK_ABA_CODE"] <- null;
            ::jstatic["AuthorizeNetData.X_BANK_ABA_CODE"] <- "x_bank_aba_code";
        }
        return ::jstatic["AuthorizeNetData.X_BANK_ABA_CODE"];
    }
    function staticSet_X_BANK_ABA_CODE(value) {
        ::jstatic["AuthorizeNetData.X_BANK_ABA_CODE"] <- value;
        return value;
    };
    function staticGet_X_BANK_ACCT_NUM() {
        if (!("AuthorizeNetData.X_BANK_ACCT_NUM" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_BANK_ACCT_NUM"] <- null;
            ::jstatic["AuthorizeNetData.X_BANK_ACCT_NUM"] <- "x_bank_acct_num";
        }
        return ::jstatic["AuthorizeNetData.X_BANK_ACCT_NUM"];
    }
    function staticSet_X_BANK_ACCT_NUM(value) {
        ::jstatic["AuthorizeNetData.X_BANK_ACCT_NUM"] <- value;
        return value;
    };
    function staticGet_X_BANK_ACCT_TYPE() {
        if (!("AuthorizeNetData.X_BANK_ACCT_TYPE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_BANK_ACCT_TYPE"] <- null;
            ::jstatic["AuthorizeNetData.X_BANK_ACCT_TYPE"] <- "x_bank_acct_type";
        }
        return ::jstatic["AuthorizeNetData.X_BANK_ACCT_TYPE"];
    }
    function staticSet_X_BANK_ACCT_TYPE(value) {
        ::jstatic["AuthorizeNetData.X_BANK_ACCT_TYPE"] <- value;
        return value;
    };
    function staticGet_X_BANK_NAME() {
        if (!("AuthorizeNetData.X_BANK_NAME" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_BANK_NAME"] <- null;
            ::jstatic["AuthorizeNetData.X_BANK_NAME"] <- "x_bank_name";
        }
        return ::jstatic["AuthorizeNetData.X_BANK_NAME"];
    }
    function staticSet_X_BANK_NAME(value) {
        ::jstatic["AuthorizeNetData.X_BANK_NAME"] <- value;
        return value;
    };
    function staticGet_X_BANK_ACCT_NAME() {
        if (!("AuthorizeNetData.X_BANK_ACCT_NAME" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_BANK_ACCT_NAME"] <- null;
            ::jstatic["AuthorizeNetData.X_BANK_ACCT_NAME"] <- "x_bank_acct_name";
        }
        return ::jstatic["AuthorizeNetData.X_BANK_ACCT_NAME"];
    }
    function staticSet_X_BANK_ACCT_NAME(value) {
        ::jstatic["AuthorizeNetData.X_BANK_ACCT_NAME"] <- value;
        return value;
    };
    function staticGet_X_ECHECK_TYPE() {
        if (!("AuthorizeNetData.X_ECHECK_TYPE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_ECHECK_TYPE"] <- null;
            ::jstatic["AuthorizeNetData.X_ECHECK_TYPE"] <- "x_echeck_type";
        }
        return ::jstatic["AuthorizeNetData.X_ECHECK_TYPE"];
    }
    function staticSet_X_ECHECK_TYPE(value) {
        ::jstatic["AuthorizeNetData.X_ECHECK_TYPE"] <- value;
        return value;
    };
    function staticGet_X_CARD_NUM() {
        if (!("AuthorizeNetData.X_CARD_NUM" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_CARD_NUM"] <- null;
            ::jstatic["AuthorizeNetData.X_CARD_NUM"] <- "x_card_num";
        }
        return ::jstatic["AuthorizeNetData.X_CARD_NUM"];
    }
    function staticSet_X_CARD_NUM(value) {
        ::jstatic["AuthorizeNetData.X_CARD_NUM"] <- value;
        return value;
    };
    function staticGet_X_EXP_DATE() {
        if (!("AuthorizeNetData.X_EXP_DATE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_EXP_DATE"] <- null;
            ::jstatic["AuthorizeNetData.X_EXP_DATE"] <- "x_exp_date";
        }
        return ::jstatic["AuthorizeNetData.X_EXP_DATE"];
    }
    function staticSet_X_EXP_DATE(value) {
        ::jstatic["AuthorizeNetData.X_EXP_DATE"] <- value;
        return value;
    };
    function staticGet_X_CARD_CODE() {
        if (!("AuthorizeNetData.X_CARD_CODE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_CARD_CODE"] <- null;
            ::jstatic["AuthorizeNetData.X_CARD_CODE"] <- "x_card_code";
        }
        return ::jstatic["AuthorizeNetData.X_CARD_CODE"];
    }
    function staticSet_X_CARD_CODE(value) {
        ::jstatic["AuthorizeNetData.X_CARD_CODE"] <- value;
        return value;
    };
    function staticGet_X_TRANS_ID() {
        if (!("AuthorizeNetData.X_TRANS_ID" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_TRANS_ID"] <- null;
            ::jstatic["AuthorizeNetData.X_TRANS_ID"] <- "x_trans_id";
        }
        return ::jstatic["AuthorizeNetData.X_TRANS_ID"];
    }
    function staticSet_X_TRANS_ID(value) {
        ::jstatic["AuthorizeNetData.X_TRANS_ID"] <- value;
        return value;
    };
    function staticGet_X_AUTH_CODE() {
        if (!("AuthorizeNetData.X_AUTH_CODE" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_AUTH_CODE"] <- null;
            ::jstatic["AuthorizeNetData.X_AUTH_CODE"] <- "x_auth_code";
        }
        return ::jstatic["AuthorizeNetData.X_AUTH_CODE"];
    }
    function staticSet_X_AUTH_CODE(value) {
        ::jstatic["AuthorizeNetData.X_AUTH_CODE"] <- value;
        return value;
    };
    function staticGet_X_PO_NUM() {
        if (!("AuthorizeNetData.X_PO_NUM" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_PO_NUM"] <- null;
            ::jstatic["AuthorizeNetData.X_PO_NUM"] <- "x_po_num";
        }
        return ::jstatic["AuthorizeNetData.X_PO_NUM"];
    }
    function staticSet_X_PO_NUM(value) {
        ::jstatic["AuthorizeNetData.X_PO_NUM"] <- value;
        return value;
    };
    function staticGet_X_TAX() {
        if (!("AuthorizeNetData.X_TAX" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_TAX"] <- null;
            ::jstatic["AuthorizeNetData.X_TAX"] <- "x_tax";
        }
        return ::jstatic["AuthorizeNetData.X_TAX"];
    }
    function staticSet_X_TAX(value) {
        ::jstatic["AuthorizeNetData.X_TAX"] <- value;
        return value;
    };
    function staticGet_X_TAX_EXEMPT() {
        if (!("AuthorizeNetData.X_TAX_EXEMPT" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_TAX_EXEMPT"] <- null;
            ::jstatic["AuthorizeNetData.X_TAX_EXEMPT"] <- "x_tax_exempt";
        }
        return ::jstatic["AuthorizeNetData.X_TAX_EXEMPT"];
    }
    function staticSet_X_TAX_EXEMPT(value) {
        ::jstatic["AuthorizeNetData.X_TAX_EXEMPT"] <- value;
        return value;
    };
    function staticGet_X_FREIGHT() {
        if (!("AuthorizeNetData.X_FREIGHT" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_FREIGHT"] <- null;
            ::jstatic["AuthorizeNetData.X_FREIGHT"] <- "x_freight";
        }
        return ::jstatic["AuthorizeNetData.X_FREIGHT"];
    }
    function staticSet_X_FREIGHT(value) {
        ::jstatic["AuthorizeNetData.X_FREIGHT"] <- value;
        return value;
    };
    function staticGet_X_DUTY() {
        if (!("AuthorizeNetData.X_DUTY" in ::jstatic)) {
            ::jstatic["AuthorizeNetData.X_DUTY"] <- null;
            ::jstatic["AuthorizeNetData.X_DUTY"] <- "x_duty";
        }
        return ::jstatic["AuthorizeNetData.X_DUTY"];
    }
    function staticSet_X_DUTY(value) {
        ::jstatic["AuthorizeNetData.X_DUTY"] <- value;
        return value;
    };
    

    function jinit_AuthorizeNetData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AuthorizeNetData();
        return this;
    }
}


