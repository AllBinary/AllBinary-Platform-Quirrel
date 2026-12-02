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
// package org.allbinary.game.displayable.canvas

::CommandRunnable <- class(::JObject) {
    static jclassname = "CommandRunnable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " Runnable ";
    logUtil = null;
    commonStrings = null;
    commandFormInputProcessor = null;
    command = null;

    function initFields_CommandRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_CommandRunnable_2(commandFormInputProcessor, command) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommandRunnable();
        this.commandFormInputProcessor = commandFormInputProcessor;
        this.command = command;
        return this;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            local canvas = this.commandFormInputProcessor.getCanvas_0();
            local commandListener = canvas.getCustomCommandListener_0();
            commandListener.commandAction_2(this.command, canvas);
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


