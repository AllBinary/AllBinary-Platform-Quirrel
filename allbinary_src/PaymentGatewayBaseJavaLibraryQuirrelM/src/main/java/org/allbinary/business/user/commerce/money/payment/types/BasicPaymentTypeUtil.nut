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

::BasicPaymentTypeUtil <- class(::JObject) {
    static jclassname = "BasicPaymentTypeUtil";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicPaymentTypeUtil"];
    paymentTypeVector = null;

    function initFields_BasicPaymentTypeUtil() {
        this.paymentTypeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::BasicPaymentTypeUtil.jclinitstate[0] != 3) {
            ::jclinit(::BasicPaymentTypeUtil);
            if (!("BasicPaymentTypeUtil.instance" in ::jstatic)) {
                ::jstatic["BasicPaymentTypeUtil.instance"] <- null;
                ::jstatic["BasicPaymentTypeUtil.instance"] <- ::BasicPaymentTypeUtil().jinit_BasicPaymentTypeUtil_0();
            }
        }
        return ::jstatic["BasicPaymentTypeUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicPaymentTypeUtil.jclinitstate[0] != 3) ::jclinit(::BasicPaymentTypeUtil);
        ::jstatic["BasicPaymentTypeUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicPaymentTypeUtil, ["instance"]);
        {
        }
    }
    
    

    function getInstance_0() {
        return ::BasicPaymentTypeUtil.staticGet_instance();
    }
    

    function jinit_BasicPaymentTypeUtil_0() {
        if (::BasicPaymentTypeUtil.jclinitstate[0] != 3) ::jclinit(::BasicPaymentTypeUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicPaymentTypeUtil();
        return this;
    }
    

    function add_1(paymentType) {
        this.paymentTypeVector.add_1(paymentType);
    }
    

    function get_1(paymentTypeString) {
        local size = this.paymentTypeVector.size_0();
        for (local i = 0; (i < size); i++) {
            local paymentType = this.paymentTypeVector.get_1(i);
            if ((::jcall(::jcall(paymentType, "getName_0"), "compareTo_1", paymentTypeString) == 0)) {
                return paymentType;
            }
        }
        throw ::Exception().jinit_Exception_1(("Unknown PaymentType: " + paymentTypeString));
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


