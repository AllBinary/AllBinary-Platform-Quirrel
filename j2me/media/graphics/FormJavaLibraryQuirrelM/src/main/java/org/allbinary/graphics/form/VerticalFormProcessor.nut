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
// package org.allbinary.graphics.form

::VerticalFormProcessor <- class(::Processor) {
    static jclassname = "VerticalFormProcessor";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    scrollCurrentSelectionForm = null;

    function initFields_VerticalFormProcessor() {
        ;
    }
    

    function jinit_VerticalFormProcessor_1(scrollCurrentSelectionForm) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_VerticalFormProcessor();
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm;
        return this;
    }
    

    function process_0() {
        this.scrollCurrentSelectionForm.processVerticalForm_0();
        { let jso1 = this.scrollCurrentSelectionForm; jso1.processor = ::Processor.getInstance_0() };
    }
}


