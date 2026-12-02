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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim

::AuthorizeNetSimData <- class(::JObject) {
    static jclassname = "AuthorizeNetSimData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim";
    static jinterfaces = " ";

    function initFields_AuthorizeNetSimData() {
    }
    function staticGet_X_FP_HASH() {
        if (!("AuthorizeNetSimData.X_FP_HASH" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_FP_HASH"] <- null;
            ::jstatic["AuthorizeNetSimData.X_FP_HASH"] <- "x_fp_hash";
        }
        return ::jstatic["AuthorizeNetSimData.X_FP_HASH"];
    }
    function staticSet_X_FP_HASH(value) {
        ::jstatic["AuthorizeNetSimData.X_FP_HASH"] <- value;
        return value;
    };
    function staticGet_X_FP_SEQUENCE() {
        if (!("AuthorizeNetSimData.X_FP_SEQUENCE" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_FP_SEQUENCE"] <- null;
            ::jstatic["AuthorizeNetSimData.X_FP_SEQUENCE"] <- "x_fp_sequence";
        }
        return ::jstatic["AuthorizeNetSimData.X_FP_SEQUENCE"];
    }
    function staticSet_X_FP_SEQUENCE(value) {
        ::jstatic["AuthorizeNetSimData.X_FP_SEQUENCE"] <- value;
        return value;
    };
    function staticGet_X_FP_TIMESTAMP() {
        if (!("AuthorizeNetSimData.X_FP_TIMESTAMP" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_FP_TIMESTAMP"] <- null;
            ::jstatic["AuthorizeNetSimData.X_FP_TIMESTAMP"] <- "x_fp_timestamp";
        }
        return ::jstatic["AuthorizeNetSimData.X_FP_TIMESTAMP"];
    }
    function staticSet_X_FP_TIMESTAMP(value) {
        ::jstatic["AuthorizeNetSimData.X_FP_TIMESTAMP"] <- value;
        return value;
    };
    function staticGet_X_SHOW_FORM() {
        if (!("AuthorizeNetSimData.X_SHOW_FORM" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_SHOW_FORM"] <- null;
            ::jstatic["AuthorizeNetSimData.X_SHOW_FORM"] <- "x_show_form";
        }
        return ::jstatic["AuthorizeNetSimData.X_SHOW_FORM"];
    }
    function staticSet_X_SHOW_FORM(value) {
        ::jstatic["AuthorizeNetSimData.X_SHOW_FORM"] <- value;
        return value;
    };
    function staticGet_X_HEADER_HTML_PAYMENT_FORM() {
        if (!("AuthorizeNetSimData.X_HEADER_HTML_PAYMENT_FORM" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_PAYMENT_FORM"] <- null;
            ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_PAYMENT_FORM"] <- "x_header_html_payment_form";
        }
        return ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_PAYMENT_FORM"];
    }
    function staticSet_X_HEADER_HTML_PAYMENT_FORM(value) {
        ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_PAYMENT_FORM"] <- value;
        return value;
    };
    function staticGet_X_FOOTER_HTML_PAYMENT_FORM() {
        if (!("AuthorizeNetSimData.X_FOOTER_HTML_PAYMENT_FORM" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_PAYMENT_FORM"] <- null;
            ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_PAYMENT_FORM"] <- "x_footer_html_payment_form";
        }
        return ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_PAYMENT_FORM"];
    }
    function staticSet_X_FOOTER_HTML_PAYMENT_FORM(value) {
        ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_PAYMENT_FORM"] <- value;
        return value;
    };
    function staticGet_X_HEADER_HTML_RECEIPT() {
        if (!("AuthorizeNetSimData.X_HEADER_HTML_RECEIPT" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_RECEIPT"] <- null;
            ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_RECEIPT"] <- "x_header_html_receipt";
        }
        return ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_RECEIPT"];
    }
    function staticSet_X_HEADER_HTML_RECEIPT(value) {
        ::jstatic["AuthorizeNetSimData.X_HEADER_HTML_RECEIPT"] <- value;
        return value;
    };
    function staticGet_X_FOOTER_HTML_RECEIPT() {
        if (!("AuthorizeNetSimData.X_FOOTER_HTML_RECEIPT" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_RECEIPT"] <- null;
            ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_RECEIPT"] <- "x_footer_html_receipt";
        }
        return ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_RECEIPT"];
    }
    function staticSet_X_FOOTER_HTML_RECEIPT(value) {
        ::jstatic["AuthorizeNetSimData.X_FOOTER_HTML_RECEIPT"] <- value;
        return value;
    };
    function staticGet_X_RECEIPT_LINK_TEXT() {
        if (!("AuthorizeNetSimData.X_RECEIPT_LINK_TEXT" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_TEXT"] <- null;
            ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_TEXT"] <- "x_receipt_link_text";
        }
        return ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_TEXT"];
    }
    function staticSet_X_RECEIPT_LINK_TEXT(value) {
        ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_TEXT"] <- value;
        return value;
    };
    function staticGet_X_RECEIPT_LINK_URL() {
        if (!("AuthorizeNetSimData.X_RECEIPT_LINK_URL" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_URL"] <- null;
            ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_URL"] <- "x_receipt_link_url";
        }
        return ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_URL"];
    }
    function staticSet_X_RECEIPT_LINK_URL(value) {
        ::jstatic["AuthorizeNetSimData.X_RECEIPT_LINK_URL"] <- value;
        return value;
    };
    function staticGet_X_LOGO_URL() {
        if (!("AuthorizeNetSimData.X_LOGO_URL" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_LOGO_URL"] <- null;
            ::jstatic["AuthorizeNetSimData.X_LOGO_URL"] <- "x_logo_url";
        }
        return ::jstatic["AuthorizeNetSimData.X_LOGO_URL"];
    }
    function staticSet_X_LOGO_URL(value) {
        ::jstatic["AuthorizeNetSimData.X_LOGO_URL"] <- value;
        return value;
    };
    function staticGet_X_BACKGROUND_URL() {
        if (!("AuthorizeNetSimData.X_BACKGROUND_URL" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_BACKGROUND_URL"] <- null;
            ::jstatic["AuthorizeNetSimData.X_BACKGROUND_URL"] <- "x_background_url";
        }
        return ::jstatic["AuthorizeNetSimData.X_BACKGROUND_URL"];
    }
    function staticSet_X_BACKGROUND_URL(value) {
        ::jstatic["AuthorizeNetSimData.X_BACKGROUND_URL"] <- value;
        return value;
    };
    function staticGet_X_COLOR_BACKGROUND() {
        if (!("AuthorizeNetSimData.X_COLOR_BACKGROUND" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_COLOR_BACKGROUND"] <- null;
            ::jstatic["AuthorizeNetSimData.X_COLOR_BACKGROUND"] <- "x_color_background";
        }
        return ::jstatic["AuthorizeNetSimData.X_COLOR_BACKGROUND"];
    }
    function staticSet_X_COLOR_BACKGROUND(value) {
        ::jstatic["AuthorizeNetSimData.X_COLOR_BACKGROUND"] <- value;
        return value;
    };
    function staticGet_X_COLOR_LINK() {
        if (!("AuthorizeNetSimData.X_COLOR_LINK" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_COLOR_LINK"] <- null;
            ::jstatic["AuthorizeNetSimData.X_COLOR_LINK"] <- "x_color_link";
        }
        return ::jstatic["AuthorizeNetSimData.X_COLOR_LINK"];
    }
    function staticSet_X_COLOR_LINK(value) {
        ::jstatic["AuthorizeNetSimData.X_COLOR_LINK"] <- value;
        return value;
    };
    function staticGet_X_COLOR_TEXT() {
        if (!("AuthorizeNetSimData.X_COLOR_TEXT" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_COLOR_TEXT"] <- null;
            ::jstatic["AuthorizeNetSimData.X_COLOR_TEXT"] <- "x_color_text";
        }
        return ::jstatic["AuthorizeNetSimData.X_COLOR_TEXT"];
    }
    function staticSet_X_COLOR_TEXT(value) {
        ::jstatic["AuthorizeNetSimData.X_COLOR_TEXT"] <- value;
        return value;
    };
    function staticGet_X_RELAY_URL() {
        if (!("AuthorizeNetSimData.X_RELAY_URL" in ::jstatic)) {
            ::jstatic["AuthorizeNetSimData.X_RELAY_URL"] <- null;
            ::jstatic["AuthorizeNetSimData.X_RELAY_URL"] <- "x_relay_url";
        }
        return ::jstatic["AuthorizeNetSimData.X_RELAY_URL"];
    }
    function staticSet_X_RELAY_URL(value) {
        ::jstatic["AuthorizeNetSimData.X_RELAY_URL"] <- value;
        return value;
    };
    

    function jinit_AuthorizeNetSimData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AuthorizeNetSimData();
        return this;
    }
}


