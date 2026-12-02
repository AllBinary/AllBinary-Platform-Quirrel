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

::ExitRunnable <- class(::JObject) {
    static jclassname = "ExitRunnable";
    static jpackage = "org.allbinary.midlet";
    static jinterfaces = " Runnable ";
    logUtil = null;
    commonStrings = null;
    midlet = null;
    processor = null;
    isProgress = false;

    function initFields_ExitRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_ExitRunnable_3(midlet, processor, isProgress) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ExitRunnable();
        this.midlet = midlet;
        this.isProgress = isProgress;
        this.processor = processor;
        return this;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.midlet.destroyAppInRunnable_2(false, this.isProgress);
            this.midlet.setDisplay_1(::NullCanvas.staticGet_NULL_CANVAS());
            this.midlet.notifyDestroyed_0();
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
            this.processor.process_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            try {
                this.processor.process_0();
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e2 = jcaught1;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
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


