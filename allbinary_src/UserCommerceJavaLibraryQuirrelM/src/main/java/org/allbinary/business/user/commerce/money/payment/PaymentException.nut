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

::PaymentException <- class(::Exception) {
    static jclassname = "PaymentException";
    static jpackage = "org.allbinary.business.user.commerce.money.payment";
    static jinterfaces = " ";

    function initFields_PaymentException() {
    }
    

    function jinit_PaymentException_1(error_) {
        ::Exception.jinit_Exception_1.call(this, error_);
        this.initFields_PaymentException();
        return this;
    }
}


