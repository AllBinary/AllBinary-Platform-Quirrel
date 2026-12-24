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
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction

::PaymentTransactionKeysFactory <- class(::JObject) {
    static jclassname = "PaymentTransactionKeysFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.transaction";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentTransactionKeysFactory"];
    TRXTYPE = null;
    TENDER = null;
    ACCT = null;
    EXPDATE = null;
    AMT = null;
    AUTHCODE = null;
    MICR = null;
    CHECKNUM = null;
    NAME = null;
    STREET = null;
    CITY = null;
    STATE = null;
    ZIP = null;
    DL = null;
    EMAIL = null;
    COMMENT1 = null;
    COMMENT2 = null;
    ORIGID = null;
    PONUM = null;
    DESC = null;
    DESC1TO4 = null;
    INVNUM = null;
    SHIPTOZIP = null;
    SWIPE = null;
    TAXAMT = null;
    COMMCARD = null;
    DUTYAMT = null;
    FRIEGHTAMT = null;
    ORDERDATE = null;
    TAXEXEMPT = null;
    COUNTRYCODE = null;
    CUSTCODE = null;
    CVV2 = null;
    ABA = null;
    ACCTTYPE = null;
    DISCOUNT = null;
    FIRSTNAME = null;
    LASTNAME = null;
    SHIPFROMZIP = null;
    PRENOTE = null;
    CHKTYPE = null;
    DOB = null;
    PHONENUM = null;
    SS = null;
    COMPANYNAME = null;
    COUNTRY = null;
    FREIGHTAMT = null;
    SHIPTOCITY = null;
    SHIPTOFIRSTNAME = null;
    SHIPTOLASTNAME = null;
    SHIPTOSTATE = null;
    SHIPTOSTREET = null;
    SPECIAL1 = null;
    SPECIAL2 = null;
    SPECIAL3 = null;
    PARTNER = null;
    VENDOR = null;
    USER = null;
    PWD = null;
    CHKNUM = null;
    AVSADDR = null;
    AVSZIP = null;
    PNREF = null;
    RESPMSG = null;
    RESULT = null;
    ORIGRESULT = null;
    STATUS = null;
    FRAUDCODE = null;
    FRAUDMSG = null;
    ERRCODE = null;
    SCORE = null;
    REASON1 = null;
    REASON2 = null;
    REASON3 = null;
    EXCEPTION1 = null;
    EXCEPTION2 = null;
    EXCEPTION3 = null;
    EXCEPTION4 = null;
    EXCEPTION5 = null;
    EXCEPTION6 = null;
    EXCEPTION7 = null;

    function initFields_PaymentTransactionKeysFactory() {
        this.TRXTYPE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("TRXTYPE");
        this.TENDER = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("TENDER");
        this.ACCT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ACCT");
        this.EXPDATE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXPDATE");
        this.AMT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("AMT");
        this.AUTHCODE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("AUTHCODE");
        this.MICR = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("MICR");
        this.CHECKNUM = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("CHECKNUM");
        this.NAME = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("NAME");
        this.STREET = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("STREET");
        this.CITY = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("CITY");
        this.STATE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("STATE");
        this.ZIP = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ZIP");
        this.DL = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("DL");
        this.EMAIL = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EMAIL");
        this.COMMENT1 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("COMMENT1");
        this.COMMENT2 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("COMMENT2");
        this.ORIGID = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ORIGID");
        this.PONUM = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("PONUM");
        this.DESC = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("PaymentTransactionDESC");
        this.DESC1TO4 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("DESC1TO4");
        this.INVNUM = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("INVNUM");
        this.SHIPTOZIP = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SHIPTOZIP");
        this.SWIPE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SWIPE");
        this.TAXAMT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("TAXAMT");
        this.COMMCARD = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("COMMCARD");
        this.DUTYAMT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("DUTYAMT");
        this.FRIEGHTAMT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("FRIEGHTAMT");
        this.ORDERDATE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ORDERDATE");
        this.TAXEXEMPT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("TAXEXEMPT");
        this.COUNTRYCODE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("COUNTRYCODE");
        this.CUSTCODE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("CUSTCODE");
        this.CVV2 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("CVV2");
        this.ABA = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ABA");
        this.ACCTTYPE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ACCTTYPE");
        this.DISCOUNT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("DISCOUNT");
        this.FIRSTNAME = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("FIRSTNAME");
        this.LASTNAME = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("LASNAME");
        this.SHIPFROMZIP = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SHIPFROMZIP");
        this.PRENOTE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("PRENOTE");
        this.CHKTYPE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("CHKTYPE");
        this.DOB = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("DOB");
        this.PHONENUM = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("PHONENUM");
        this.SS = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SS");
        this.COMPANYNAME = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("COMPANYNAME");
        this.COUNTRY = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("COUNTRY");
        this.FREIGHTAMT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("FREIGHTAMT");
        this.SHIPTOCITY = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SHIPTOCITY");
        this.SHIPTOFIRSTNAME = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SHIPTOFIRSTNAME");
        this.SHIPTOLASTNAME = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SHIPTOLASTNAME");
        this.SHIPTOSTATE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SHIPTOSTATE");
        this.SHIPTOSTREET = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SHIPTOSTREET");
        this.SPECIAL1 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SPECIAL1");
        this.SPECIAL2 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SPECIAL2");
        this.SPECIAL3 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SPECIAL3");
        this.PARTNER = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("PARTNER");
        this.VENDOR = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("VENDOR");
        this.USER = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("USER");
        this.PWD = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("PWD");
        this.CHKNUM = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("CHKNUM");
        this.AVSADDR = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("AVSADDR");
        this.AVSZIP = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("AVSZIP");
        this.PNREF = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("PNREF");
        this.RESPMSG = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("RESPMSG");
        this.RESULT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("RESULT");
        this.ORIGRESULT = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ORIGRESULT");
        this.STATUS = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("STATUS");
        this.FRAUDCODE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("FRAUDCODE");
        this.FRAUDMSG = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("FRAUDMSG");
        this.ERRCODE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("ERRCODE");
        this.SCORE = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("SCORE");
        this.REASON1 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("REASON1");
        this.REASON2 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("REASON2");
        this.REASON3 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("REASON3");
        this.EXCEPTION1 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXCEPTION1");
        this.EXCEPTION2 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXCEPTION2");
        this.EXCEPTION3 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXCEPTION3");
        this.EXCEPTION4 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXCEPTION4");
        this.EXCEPTION5 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXCEPTION5");
        this.EXCEPTION6 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXCEPTION6");
        this.EXCEPTION7 = ::PaymentTransactionKeys().jinit_PaymentTransactionKeys_1("EXCEPTION7");
    }

    function jinit_PaymentTransactionKeysFactory_0() {
        if (::PaymentTransactionKeysFactory.jclinitstate[0] != 3) ::jclinit(::PaymentTransactionKeysFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTransactionKeysFactory();
        return this;
    }
    function staticGet_instance() {
        if (::PaymentTransactionKeysFactory.jclinitstate[0] != 3) {
            ::jclinit(::PaymentTransactionKeysFactory);
            if (!("PaymentTransactionKeysFactory.instance" in ::jstatic)) {
                ::jstatic["PaymentTransactionKeysFactory.instance"] <- null;
                ::jstatic["PaymentTransactionKeysFactory.instance"] <- ::PaymentTransactionKeysFactory().jinit_PaymentTransactionKeysFactory_0();
            }
        }
        return ::jstatic["PaymentTransactionKeysFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PaymentTransactionKeysFactory.jclinitstate[0] != 3) ::jclinit(::PaymentTransactionKeysFactory);
        ::jstatic["PaymentTransactionKeysFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentTransactionKeysFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PaymentTransactionKeysFactory.staticGet_instance();
    }
}


