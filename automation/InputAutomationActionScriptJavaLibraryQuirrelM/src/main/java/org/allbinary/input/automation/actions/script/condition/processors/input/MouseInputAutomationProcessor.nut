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
// package org.allbinary.input.automation.actions.script.condition.processors.input

::MouseInputAutomationProcessor <- class(::JObject) {
    static jclassname = "MouseInputAutomationProcessor";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_MouseInputAutomationProcessor() {
    }
    

    function jinit_MouseInputAutomationProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MouseInputAutomationProcessor();
        return this;
    }
    

    function process_1(mouseActionScriptInputInterface) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Start - Processing Mouse Input at: ").append_1(::jcall(mouseActionScriptInputInterface.getPoint_0(), "toString_0")).append_1(" clicks: ").appendint_1(mouseActionScriptInputInterface.getButtonClicks_0()), "toString_0"), "MouseInputAutomationProcessor", commonStrings.PROCESS);
        local inputRobotInterface = mouseActionScriptInputInterface.getInputRobotInterface_0();
        if (((mouseActionScriptInputInterface.getPoint_0().x != ::jint(-1)) && (mouseActionScriptInputInterface.getPoint_0().y != ::jint(-1)))) {
            inputRobotInterface.mouseMove_1(mouseActionScriptInputInterface.getPoint_0());
        }
        ::Thread.sleep_1(mouseActionScriptInputInterface.getTime_0());
        if ((mouseActionScriptInputInterface.getButtonClicks_0() != 0)) {
            inputRobotInterface.mousePress_1(mouseActionScriptInputInterface.getButtonClicks_0());
            ::Thread.sleep_1(mouseActionScriptInputInterface.getTime_0());
            inputRobotInterface.mouseRelease_1(mouseActionScriptInputInterface.getButtonClicks_0());
        }
        ::Thread.sleep_1(mouseActionScriptInputInterface.getTime_0());
    }
}


