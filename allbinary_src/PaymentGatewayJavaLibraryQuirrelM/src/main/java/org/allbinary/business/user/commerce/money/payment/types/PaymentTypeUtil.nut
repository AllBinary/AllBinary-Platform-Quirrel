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
// package org.allbinary.business.user.commerce.money.payment.types

::PaymentTypeUtil <- class(::JObject) {
    static jclassname = "PaymentTypeUtil";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentTypeUtil"];
    logUtil = null;
    commonStrings = null;
    PAYMENTGATEWAYFILEPATHSTRING = null;
    SHIPPINGMETHODSFILENAME = null;
    defaultName = null;
    paymentTypeVector = null;

    function initFields_PaymentTypeUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.SHIPPINGMETHODSFILENAME = "paymentGatewayTypes.xml";
        this.defaultName = null;
        this.paymentTypeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::PaymentTypeUtil.jclinitstate[0] != 3) {
            ::jclinit(::PaymentTypeUtil);
            if (!("PaymentTypeUtil.instance" in ::jstatic)) {
                ::jstatic["PaymentTypeUtil.instance"] <- null;
                ::jstatic["PaymentTypeUtil.instance"] <- ::PaymentTypeUtil().jinit_PaymentTypeUtil_0();
            }
        }
        return ::jstatic["PaymentTypeUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PaymentTypeUtil.jclinitstate[0] != 3) ::jclinit(::PaymentTypeUtil);
        ::jstatic["PaymentTypeUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentTypeUtil, ["instance"]);
        {
        }
    }
    
    

    function getInstance_0() {
        return ::PaymentTypeUtil.staticGet_instance();
    }
    

    function jinit_PaymentTypeUtil_0() {
        if (::PaymentTypeUtil.jclinitstate[0] != 3) ::jclinit(::PaymentTypeUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTypeUtil();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local sep = ::AbPathData.getInstance_0().SEPARATOR;
        stringBuffer.append_1(sep);
        stringBuffer.append_1("generic");
        stringBuffer.append_1(sep);
        stringBuffer.append_1("user");
        stringBuffer.append_1(sep);
        stringBuffer.append_1("commerce");
        stringBuffer.append_1(sep);
        stringBuffer.append_1("money");
        stringBuffer.append_1(sep);
        stringBuffer.append_1("payment");
        stringBuffer.append_1(sep);
        stringBuffer.append_1("gateway");
        stringBuffer.append_1(sep);
        this.PAYMENTGATEWAYFILEPATHSTRING = ::jcall(stringBuffer, "toString_0");
        return this;
    }
    

    function add_1(paymentType) {
        this.paymentTypeVector.add_1(paymentType);
    }
    

    function get_1(paymentTypeString) {
        local size = this.paymentTypeVector.size_0();
        for (local i = 0; (i < size); i++) {
            local paymentType = this.paymentTypeVector.get_1(i);
            if ((::jcall(::jcall(paymentType.getBasicPaymentType_0(), "getName_0"), "compareTo_1", paymentTypeString) == 0)) {
                return paymentType;
            }
        }
        throw ::Exception().jinit_Exception_1(("Unknown PaymentType: " + paymentTypeString));
    }
    

    function initDefault_1(storeName) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
            this.logUtil.putF_3(("initDefault Payment: " + this.defaultName), this, "initDefault");
        }
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.defaultName)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
            stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
            stringBuffer.append_1(storeName);
            stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
            stringBuffer.append_1(this.PAYMENTGATEWAYFILEPATHSTRING);
            local abPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), this.SHIPPINGMETHODSFILENAME);
            local data = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(abPath);
            local document = ::DomDocumentHelper.create_1(data);
            local nodeList = document.getElementsByTagName_1(::PaymentGatewaysData.staticGet_NAME());
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local node = nodeList.item_1(index);
                local defaultPaymentGatewayNode = ::DomSearchHelper.getNode_2(::EntryData.getInstance_0().DEFAULT, node.getChildNodes_0());
                local defaultPaymentGatewayNodeValue = ::DomNodeHelper.getTextNodeValue_1(defaultPaymentGatewayNode);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
                    this.logUtil.putF_3(("DefaultPaymentGatewayNodeValue: " + defaultPaymentGatewayNodeValue), this, "initDefault");
                }
                if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", defaultPaymentGatewayNodeValue)) {
                    this.defaultName = defaultPaymentGatewayNodeValue;
                }
            }
        }
    }
    

    function getDefault_1(storeName) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "getDefault");
        }
        this.initDefault_1(storeName);
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.defaultName)) {
            return this.get_1(this.defaultName);
        }
        throw ::Exception().jinit_Exception_1(("No Default: " + this.defaultName));
    }
    

    function isContain_1(paymentType) {
        return ::jcall(this.paymentTypeVector, "contains_1", paymentType);
    }
    

    function difference_1(a_PaymentTypeVector) {
        local diff = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = this.paymentTypeVector.size_0();
        for (local i = 0; (i < size); i++) {
            local paymentType = this.paymentTypeVector.get_1(i);
            if (!::jcall(a_PaymentTypeVector, "contains_1", paymentType)) {
                diff.add_1(paymentType);
            }
        }
        return diff;
    }
}


