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
// package admin.tags

::PaymentTransactionTag <- class(::TableTag) {
    static jclassname = "PaymentTransactionTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_PaymentTransactionTag() {
    }
    

    function jinit_PaymentTransactionTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_PaymentTransactionTag();
        this.setTagHelperFactory_1(::PaymentTransactionHelperFactory().jinit_PaymentTransactionHelperFactory_0());
        this.setTagRequestHelperFactory_1(::PaymentTransactionHelperFactory().jinit_PaymentTransactionHelperFactory_0());
        return this;
    }
}


