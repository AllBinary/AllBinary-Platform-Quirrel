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
// package admin.taghelpers

::PaymentProcessHelper <- class(::TagHelper) {
    static jclassname = "PaymentProcessHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    paymentProcessorComponent = null;

    function initFields_PaymentProcessHelper() {
        ;
    }
    

    function jinit_PaymentProcessHelper_2(propertiesHashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_PaymentProcessHelper();
        local transformInfoInterface = ::TransformInfoHttpFactory.getInstance_2(propertiesHashMap, pageContext);
        this.paymentProcessorComponent = ::PaymentProcessorComponent().jinit_PaymentProcessorComponent_1(transformInfoInterface);
        return this;
    }
    

    function process_0() {
        return this.paymentProcessorComponent.view_0();
    }
}


