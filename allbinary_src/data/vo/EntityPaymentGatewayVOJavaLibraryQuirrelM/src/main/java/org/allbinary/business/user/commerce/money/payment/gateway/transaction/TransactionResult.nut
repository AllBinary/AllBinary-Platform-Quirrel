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

::TransactionResult <- class(::JObject) {
    static jclassname = "TransactionResult";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.transaction";
    static jinterfaces = " TransactionResultInterface ";
    logUtil = null;
    commonStrings = null;
    keyValuePairs = null;
    result = null;

    function initFields_TransactionResult() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    // jquirrel overload: String
    function jinit_TransactionResult_1_jo1(result) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransactionResult();
        try {
            this.result = result;
            local tokenizer = ::Tokenizer().jinit_Tokenizer_1(::CommonSeps.getInstance_0().AMPERSAND);
            local tokens = tokenizer.getTokensFromString_2(result, ::BasicArrayListD().jinit_BasicArrayListD_0());
            local tokenizer2 = ::Tokenizer().jinit_Tokenizer_1(::CommonSeps.getInstance_0().EQUALS);
            local hashtable = tokenizer2.getTokens_1(tokens);
            this.keyValuePairs.putAll_1(hashtable);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local exceptionMessage = "TransactionResult Constructor Failed";
            this.logUtil.putF_3(exceptionMessage, this, this.commonStrings.CONSTRUCTOR);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_TransactionResult_1_jo2(keyValuePairs) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransactionResult();
        keyValuePairs = keyValuePairs;
        this.result = "Needs to have the hashmap converted to string for other constructor";
        return this;
    }

    // Quirrel: Java overloads of jinit_TransactionResult_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TransactionResult_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_TransactionResult_1_jo1(jarg0);
        return this.jinit_TransactionResult_1_jo2(jarg0);
    }
    

    function toString_0() {
        return this.result;
    }
    

    function toHashMap_0() {
        return this.keyValuePairs;
    }
    

    function getAllPossibleKeys_0() {
        local paymentTransactionKeysFactory = ::PaymentTransactionKeysFactory.getInstance_0();
        local verisignResponseKeys = ::BasicArrayListD().jinit_BasicArrayListD_0();
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.RESULT, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.PNREF, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.RESPMSG, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.AUTHCODE, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.AVSADDR, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.AVSZIP, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.ORIGRESULT, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.STATUS, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.FRAUDCODE, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.FRAUDMSG, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.ERRCODE, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.SCORE, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.REASON1, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.REASON2, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.REASON3, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.EXCEPTION1, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.EXCEPTION2, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.EXCEPTION3, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.EXCEPTION4, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.EXCEPTION5, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.EXCEPTION6, "toString_0"));
        verisignResponseKeys.add_1(::jcall(paymentTransactionKeysFactory.EXCEPTION7, "toString_0"));
        return verisignResponseKeys;
    }
    

    function getValues_0() {
        local keyVector = this.getAllPossibleKeys_0();
        local valueVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = keyVector.size_0();
        for (local i = 0; (i < size); i++) {
            local key = keyVector.get_1(i);
            if (this.keyValuePairs.containsKey_1(key)) {
                valueVector.add_1(this.keyValuePairs.get_1(key));
            } else {
                local stringUtil = ::StringUtil.getInstance_0();
                valueVector.add_1(stringUtil.EMPTY_STRING);
            }
        }
        return valueVector;
    }
    

    function getPnRef_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().PNREF, "toString_0"));
    }
    

    function getRespMsg_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().RESPMSG, "toString_0"));
    }
    

    function getResult_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().RESULT, "toString_0"));
    }
    

    function getScore_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().SCORE, "toString_0"));
    }
    

    function getStatus_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().STATUS, "toString_0"));
    }
    

    function getFraudCode_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().FRAUDCODE, "toString_0"));
    }
    

    function getFraudMsg_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().FRAUDMSG, "toString_0"));
    }
    

    function getOrigResult_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().ORIGRESULT, "toString_0"));
    }
    

    function getAvsAddr_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().AVSADDR, "toString_0"));
    }
    

    function getAvsZip_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().AVSZIP, "toString_0"));
    }
    

    function getErrCode_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().ERRCODE, "toString_0"));
    }
    

    function getException1_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().EXCEPTION1, "toString_0"));
    }
    

    function getException2_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().EXCEPTION2, "toString_0"));
    }
    

    function getException3_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().EXCEPTION3, "toString_0"));
    }
    

    function getException4_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().EXCEPTION4, "toString_0"));
    }
    

    function getException5_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().EXCEPTION5, "toString_0"));
    }
    

    function getException6_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().EXCEPTION6, "toString_0"));
    }
    

    function getException7_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().EXCEPTION7, "toString_0"));
    }
    

    function getReason1_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().REASON1, "toString_0"));
    }
    

    function getReason2_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().REASON2, "toString_0"));
    }
    

    function getReason3_0() {
        return this.keyValuePairs.get_1(::jcall(::PaymentTransactionKeysFactory.getInstance_0().REASON3, "toString_0"));
    }
}


