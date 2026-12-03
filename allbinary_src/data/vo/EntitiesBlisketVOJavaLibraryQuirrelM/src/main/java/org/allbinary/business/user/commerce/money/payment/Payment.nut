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

::Payment <- class(::JObject) {
    static jclassname = "Payment";
    static jpackage = "org.allbinary.business.user.commerce.money.payment";
    static jinterfaces = " PaymentInterface DomNodeInterface ";
    name = null;
    expiration = null;
    encryption = null;
    number = null;
    id = null;
    type_ = null;
    tenderType = null;
    transactionType = null;
    aba = null;
    account = null;
    accountType = null;
    authorizationCode = null;
    checkNumber = null;
    checkType = null;
    driversLicense = null;
    magneticInkCheckReader = null;
    isDefault = false;

    function initFields_Payment() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.isDefault = false;
    }
    

    // jquirrel overload: HashMap
    function jinit_Payment_1_jo1(payment) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Payment();
        this.name = payment.get_1(::PaymentData.staticGet_NAME());
        this.type_ = payment.get_1(::PaymentData.staticGet_TYPE());
        this.expiration = payment.get_1(::PaymentData.staticGet_EXPIRATION());
        this.encryption = payment.get_1(::EntryData.getInstance_0().ENCRYPTION);
        this.number = ::SuperCrypt().jinit_SuperCrypt_1(::jcall(this.encryption, "intValue_0")).decrypt_1(payment.get_1(::PaymentData.staticGet_NUMBER()));
        this.id = payment.get_1(::PaymentData.staticGet_ID());
        local def = payment.get_1(::EntryData.getInstance_0().DEFAULT);
        if (((def != null) && (::jcall(def, "compareTo_1", ::EntryData.getInstance_0().DEFAULT) == 0))) {
            this.isDefault = true;
        } else {
            this.isDefault = false;
        }
        this.tenderType = payment.get_1(::PaymentData.staticGet_TENDERTYPE());
        this.transactionType = payment.get_1(::PaymentData.staticGet_TRANSACTIONTYPE());
        this.aba = payment.get_1(::PaymentData.staticGet_ABA());
        this.account = payment.get_1(::PaymentData.staticGet_ACCOUNT());
        this.accountType = payment.get_1(::PaymentData.staticGet_ACCOUNTTYPE());
        this.authorizationCode = payment.get_1(::PaymentData.staticGet_AUTHORIZATIONCODE());
        this.checkNumber = payment.get_1(::PaymentData.staticGet_CHECKNUMBER());
        this.checkType = payment.get_1(::PaymentData.staticGet_CHECKTYPE());
        this.driversLicense = payment.get_1(::PaymentData.staticGet_DRIVERSLICENSE());
        this.magneticInkCheckReader = payment.get_1(::PaymentData.staticGet_MAGNETICINKCHECKREADER());
        return this;
    }
    

    // jquirrel overload: ServletRequest
    function jinit_Payment_1_jo2(request) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Payment();
        this.name = request.getParameter_1(::PaymentData.staticGet_NAME());
        this.type_ = request.getParameter_1(::PaymentData.staticGet_TYPE());
        this.expiration = request.getParameter_1(::PaymentData.staticGet_EXPIRATION());
        this.number = request.getParameter_1(::PaymentData.staticGet_NUMBER());
        this.tenderType = request.getParameter_1(::PaymentData.staticGet_TENDERTYPE());
        this.transactionType = request.getParameter_1(::PaymentData.staticGet_TRANSACTIONTYPE());
        this.aba = request.getParameter_1(::PaymentData.staticGet_ABA());
        this.account = request.getParameter_1(::PaymentData.staticGet_ACCOUNT());
        this.accountType = request.getParameter_1(::PaymentData.staticGet_ACCOUNTTYPE());
        this.authorizationCode = request.getParameter_1(::PaymentData.staticGet_AUTHORIZATIONCODE());
        this.checkNumber = request.getParameter_1(::PaymentData.staticGet_CHECKNUMBER());
        this.checkType = request.getParameter_1(::PaymentData.staticGet_CHECKTYPE());
        this.driversLicense = request.getParameter_1(::PaymentData.staticGet_DRIVERSLICENSE());
        this.magneticInkCheckReader = request.getParameter_1(::PaymentData.staticGet_MAGNETICINKCHECKREADER());
        return this;
    }

    // Quirrel: Java overloads of jinit_Payment_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_Payment_1(jarg0) {
        if (::jquirreloverload([jarg0], "HashMap")) return this.jinit_Payment_1_jo1(jarg0);
        return this.jinit_Payment_1_jo2(jarg0);
    }
    

    function jinit_Payment_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Payment();
        return this;
    }
    

    function isValid_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local aFalse = false;
        if (((this.name == null) || (::jcall(this.name, "compareTo_1", stringUtil.EMPTY_STRING) == 0))) {
            return aFalse;
        }
        if (((this.type_ == null) || (::jcall(this.type_, "compareTo_1", stringUtil.EMPTY_STRING) == 0))) {
            return aFalse;
        }
        if (((this.expiration == null) || (::jcall(this.expiration, "compareTo_1", stringUtil.EMPTY_STRING) == 0))) {
            return aFalse;
        }
        if (((this.number == null) || (::jcall(this.number, "compareTo_1", stringUtil.EMPTY_STRING) == 0))) {
            return aFalse;
        }
        if ((::jcall(this.number, "length_0") > ::CreditCardType.staticGet_MAXLEN())) {
            return aFalse;
        }
        return true;
    }
    

    function setTenderType_1(value) {
        this.tenderType = value;
    }
    

    function setTransactionType_1(value) {
        this.transactionType = value;
    }
    

    function setAuthorizationCode_1(value) {
        this.authorizationCode = value;
    }
    

    function setCheckType_1(value) {
        this.checkType = value;
    }
    

    function setCheckNumber_1(value) {
        this.checkNumber = value;
    }
    

    function setDriversLicense_1(value) {
        this.driversLicense = value;
    }
    

    function setMagneticInkCheckReader_1(value) {
        this.magneticInkCheckReader = value;
    }
    

    function setAba_1(value) {
        this.aba = value;
    }
    

    function setAccountType_1(value) {
        this.accountType = value;
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function setType_1(value) {
        this.type_ = value;
    }
    

    function setExpiration_1(value) {
        this.expiration = value;
    }
    

    function setNumber_1(value) {
        this.number = value;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function getExpiration_0() {
        return this.expiration;
    }
    

    function getEncryption_0() {
        return this.encryption;
    }
    

    function getNumber_0() {
        return this.number;
    }
    

    function getTenderType_0() {
        return this.tenderType;
    }
    

    function getTransactionType_0() {
        return this.transactionType;
    }
    

    function getAba_0() {
        return this.aba;
    }
    

    function getAccount_0() {
        return this.account;
    }
    

    function getAccountType_0() {
        return this.accountType;
    }
    

    function getAuthorizationCode_0() {
        return this.authorizationCode;
    }
    

    function getCheckNumber_0() {
        return this.checkNumber;
    }
    

    function getCheckType_0() {
        return this.checkType;
    }
    

    function getDriversLicense_0() {
        return this.driversLicense;
    }
    

    function getMagneticInkCheckReader_0() {
        return this.magneticInkCheckReader;
    }
    

    function getLastFour_0() {
        if (((::jcall(this.number, "length_0") > ::PaymentData.staticGet_MIN()) && (::jcall(this.number, "length_0") <= ::PaymentData.staticGet_MAX()))) {
            return ::jcall(this.number, "substring_1", ::jint(::jcall(this.number, "length_0") - 4));
        } else {
            return "Invalid #";
        }
    }
    

    function isDefault_0() {
        return this.isDefault;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::PaymentData.staticGet_NAME(), this.name);
        hashMap.put_2(::PaymentData.staticGet_TYPE(), this.type_);
        hashMap.put_2(::PaymentData.staticGet_EXPIRATION(), this.expiration);
        hashMap.put_2(::PaymentData.staticGet_NUMBER(), this.getLastFour_0());
        hashMap.put_2(::PaymentData.staticGet_TENDERTYPE(), this.tenderType);
        hashMap.put_2(::PaymentData.staticGet_TRANSACTIONTYPE(), this.transactionType);
        hashMap.put_2(::PaymentData.staticGet_ABA(), this.aba);
        hashMap.put_2(::PaymentData.staticGet_ACCOUNT(), this.account);
        hashMap.put_2(::PaymentData.staticGet_ACCOUNTTYPE(), this.accountType);
        hashMap.put_2(::PaymentData.staticGet_AUTHORIZATIONCODE(), this.authorizationCode);
        hashMap.put_2(::PaymentData.staticGet_CHECKNUMBER(), this.checkNumber);
        hashMap.put_2(::PaymentData.staticGet_DRIVERSLICENSE(), this.driversLicense);
        hashMap.put_2(::PaymentData.staticGet_MAGNETICINKCHECKREADER(), this.magneticInkCheckReader);
        if (this.isDefault) {
            hashMap.put_2(::EntryData.getInstance_0().DEFAULT, ::EntryData.getInstance_0().DEFAULT);
        } else {
            hashMap.put_2(::EntryData.getInstance_0().DEFAULT, ::StringUtil.getInstance_0().EMPTY_STRING);
        }
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::PaymentData.staticGet_PAYMENT(), hashMap);
        return node;
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function view_0() {
        return null;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        return null;
    }
}


