/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.graphics.displayable.screen

::CommandForm <- class(::Form) {
    static jclassname = "CommandForm";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " MyCommandInterface MenuListener ";
    static jclinitstate = [0, "CommandForm"];
    logUtil = null;
    commonStrings = null;
    repaintProcessor = null;
    commandStack = null;

    function initFields_CommandForm() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.repaintProcessor = ::ScreenRepaintProcessorFactory.getInstance_0().create_1(this);
        ;
    }
    function staticGet_NULL_COMMAND_FORM() {
        if (::CommandForm.jclinitstate[0] != 3) {
            ::jclinit(::CommandForm);
            if (!("CommandForm.NULL_COMMAND_FORM" in ::jstatic)) {
                ::jstatic["CommandForm.NULL_COMMAND_FORM"] <- null;
                ::jstatic["CommandForm.NULL_COMMAND_FORM"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["CommandForm.NULL_COMMAND_FORM"];
    }
    function staticSet_NULL_COMMAND_FORM(value) {
        if (::CommandForm.jclinitstate[0] != 3) ::jclinit(::CommandForm);
        ::jstatic["CommandForm.NULL_COMMAND_FORM"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommandForm, ["NULL_COMMAND_FORM"]);
    }
    

    function getNullCommandForm_0() {
        if (::CommandForm.jclinitstate[0] != 3) ::jclinit(::CommandForm);
        if ((::CommandForm.staticGet_NULL_COMMAND_FORM() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::CommandForm.staticSet_NULL_COMMAND_FORM(::CommandForm().jinit_CommandForm_4(::NullCommandListener.staticGet_NULL_COMMAND_LISTENER(), ::StringUtil.getInstance_0().EMPTY_STRING, ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE));
        }
        return ::CommandForm.staticGet_NULL_COMMAND_FORM();
    }
    

    function jinit_CommandForm_4(commandListener, formTitle, backgrounBasicColor, foregroundBasicColor) {
        if (::CommandForm.jclinitstate[0] != 3) ::jclinit(::CommandForm);
        ::Form.jinit_Form_1.call(this, formTitle);
        this.initFields_CommandForm();
        this.commandStack = ::StdUtil.getInstance_0().createStack_0();
        try {
            this.repaintProcessor.process_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function initCommands_1(cmdListener) {
    }
    

    function open_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "open");
    }
    

    function close_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CLOSE);
    }
    

    function update_0() {
        this.repaintProcessor.process_0();
    }
    

    function getSourceId_0() {
        return 0;
    }
    

    function addCommand_1(command) {
        this.commandStack.push_1(command);
        ::Form.addCommand_1.call(this, command);
    }
    

    function removeAllCommands_0() {
        local size = this.commandStack.size_0();
        for (local index = 0; (index < size); index++) {
            ::Form.removeCommand_1.call(this, this.commandStack.pop_0());
        }
    }
}


