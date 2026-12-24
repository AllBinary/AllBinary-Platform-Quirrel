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
// package org.allbinary.business.user.commerce.money.payment.gateway

::PaymentGatewayPageData <- class(::JObject) {
    static jclassname = "PaymentGatewayPageData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentGatewayPageData"];
    MAKEPAYMENT = null;
    CHECKOUT = null;
    SHIPPING = null;
    SHIPPINGADDRESS = null;
    SHIPPINGADDRESSACTION = null;
    BILLINGADDRESS = null;
    PAYMENT = null;
    AUTHORIZE = null;
    FINISH = null;

    function initFields_PaymentGatewayPageData() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_EXTENSION() {
        if (!("PaymentGatewayPageData.EXTENSION" in ::jstatic)) ::jstatic["PaymentGatewayPageData.EXTENSION"] <- ".jsp";
        return ::jstatic["PaymentGatewayPageData.EXTENSION"];
    }
    function staticSet_EXTENSION(value) {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayPageData);
        ::jstatic["PaymentGatewayPageData.EXTENSION"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayPageData);
            if (!("PaymentGatewayPageData.NAME" in ::jstatic)) {
                ::jstatic["PaymentGatewayPageData.NAME"] <- null;
                ::jstatic["PaymentGatewayPageData.NAME"] <- ::StringUtil.getInstance_0().EMPTY_STRING;
            }
        }
        return ::jstatic["PaymentGatewayPageData.NAME"];
    }
    function staticSet_NAME(value) {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayPageData);
        ::jstatic["PaymentGatewayPageData.NAME"] <- value;
        return value;
    };
    function staticGet_FORWARDMAKEPAYMENT() {
        if (!("PaymentGatewayPageData.FORWARDMAKEPAYMENT" in ::jstatic)) ::jstatic["PaymentGatewayPageData.FORWARDMAKEPAYMENT"] <- "MakePayment.jsp";
        return ::jstatic["PaymentGatewayPageData.FORWARDMAKEPAYMENT"];
    }
    function staticSet_FORWARDMAKEPAYMENT(value) {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayPageData);
        ::jstatic["PaymentGatewayPageData.FORWARDMAKEPAYMENT"] <- value;
        return value;
    };
    function staticGet_PAYMENTOPTIONS() {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayPageData);
            if (!("PaymentGatewayPageData.PAYMENTOPTIONS" in ::jstatic)) {
                ::jstatic["PaymentGatewayPageData.PAYMENTOPTIONS"] <- null;
                ::jstatic["PaymentGatewayPageData.PAYMENTOPTIONS"] <- ("PaymentOptions" + ::PaymentGatewayPageData.staticGet_EXTENSION());
            }
        }
        return ::jstatic["PaymentGatewayPageData.PAYMENTOPTIONS"];
    }
    function staticSet_PAYMENTOPTIONS(value) {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayPageData);
        ::jstatic["PaymentGatewayPageData.PAYMENTOPTIONS"] <- value;
        return value;
    };
    function staticGet_STARTCHECKOUT() {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayPageData);
            if (!("PaymentGatewayPageData.STARTCHECKOUT" in ::jstatic)) {
                ::jstatic["PaymentGatewayPageData.STARTCHECKOUT"] <- null;
                ::jstatic["PaymentGatewayPageData.STARTCHECKOUT"] <- ("StartCheckout" + ::PaymentGatewayPageData.staticGet_EXTENSION());
            }
        }
        return ::jstatic["PaymentGatewayPageData.STARTCHECKOUT"];
    }
    function staticSet_STARTCHECKOUT(value) {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayPageData);
        ::jstatic["PaymentGatewayPageData.STARTCHECKOUT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentGatewayPageData, ["EXTENSION", "NAME", "FORWARDMAKEPAYMENT", "PAYMENTOPTIONS", "STARTCHECKOUT"]);
    }
    

    function jinit_PaymentGatewayPageData_2(location, paymentMethod) {
        if (::PaymentGatewayPageData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayPageData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewayPageData();
        local paymentMethodString = (::PaymentGatewayPageData.staticGet_NAME() + paymentMethod);
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(location);
        stringBuffer.append_1("MakePayment");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.MAKEPAYMENT = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("Checkout");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.CHECKOUT = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("Shipping");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.SHIPPING = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("ShippingAddress");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.SHIPPINGADDRESS = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("ShippingAddressAction");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.SHIPPINGADDRESSACTION = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("BillingAddress");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.BILLINGADDRESS = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("Payment");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.PAYMENT = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("Authorize");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.AUTHORIZE = ::jcall(stringBuffer, "toString_0");
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(paymentMethodString);
        stringBuffer.append_1("PaymentFinish");
        stringBuffer.append_1(::PaymentGatewayPageData.staticGet_EXTENSION());
        this.FINISH = ::jcall(stringBuffer, "toString_0");
        return this;
    }
}


