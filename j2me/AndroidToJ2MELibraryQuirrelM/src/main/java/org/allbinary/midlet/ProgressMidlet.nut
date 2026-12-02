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
// package org.allbinary.midlet

//AndroidToJ2ME
::ProgressMidlet <- class(::AllBinaryMidlet) {
    static jclassname = "ProgressMidlet";
    static jpackage = "org.allbinary.midlet";
    static jinterfaces = " ";
    abeClientInformation = null;

    function initFields_ProgressMidlet() {
        ;
    }
    

    function jinit_ProgressMidlet_1(clientInformationFactory) {
        ::AllBinaryMidlet.jinit_AllBinaryMidlet_0.call(this);
        this.initFields_ProgressMidlet();
        ::Globals.getInstance_0().init_2(::TsUtil.getInstance_0().getClassClassLoader_1(this), ::StringUtil.getInstance_0().EMPTY_STRING);
        this.preInit_0();
        this.abeClientInformation = clientInformationFactory.getInstance_0();
        return this;
    }
    

    function preInit_0() {
    }
    

    function exitProgress_1(isProgress) {
        local processor = ::MidletExitProcessorFactory.getInstance_0().getExitInstance_1(this);
        try {
            local primaryThreadPool = ::PrimaryThreadPool.getInstance_0();
            local runnable = ::ExitRunnable().jinit_ExitRunnable_3(this, processor, isProgress);
            primaryThreadPool.runTask_1(runnable);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "exit", e);
            try {
                processor.process_0();
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e2 = jcaught1;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "exit", e);
                } else {
                    throw jcaught1;
                }
            }
            } else {
                throw jcaught0;
            }
        }
    }
}


