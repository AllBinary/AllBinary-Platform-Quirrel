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
// package org.allbinary.data.generator

::PaymentGatewayIdGenerator <- class(::UniqueIdGenerator) {
    static jclassname = "PaymentGatewayIdGenerator";
    static jpackage = "org.allbinary.data.generator";
    static jinterfaces = " ";
    IDFILE = null;

    function initFields_PaymentGatewayIdGenerator() {
        this.IDFILE = "paymentgatewayId";
    }
    

    function jinit_PaymentGatewayIdGenerator_0() {
        ::UniqueIdGenerator.jinit_UniqueIdGenerator_0.call(this);
        this.initFields_PaymentGatewayIdGenerator();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().INIT_PATH);
        stringBuffer.append_1(this.IDFILE);
        stringBuffer.append_1(::UniqueIdGenerator.staticGet_EXT());
        ::UniqueIdGenerator.setFile_2.call(this, ::jcall(stringBuffer, "toString_0"), this.IDFILE);
        return this;
    }
}


