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

::KeyboardInputAutomationProcessor <- class(::JObject) {
    static jclassname = "KeyboardInputAutomationProcessor";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_KeyboardInputAutomationProcessor() {
    }
    

    function jinit_KeyboardInputAutomationProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyboardInputAutomationProcessor();
        return this;
    }
    

    function process_1(keyActionScriptInputInterface) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.putF_3((::CommonLabels.getInstance_0().START + ::jcall(keyActionScriptInputInterface, "toString_0")), "KeyInputAutomationProcessor", commonStrings.PROCESS);
        local inputRobotInterface = keyActionScriptInputInterface.getInputRobotInterface_0();
        local integer = keyActionScriptInputInterface.getKeyArray_0();
        if ((keyActionScriptInputInterface.getDelayBetweenKeys_0() == 0)) {
            for (local index = 0; (index < keyActionScriptInputInterface.getKeyArray_0().len()); index++) {
                if (keyActionScriptInputInterface.isPress_0()) {
                    inputRobotInterface.keyPress_1(integer[index]);
                }
            }
            ::Thread.sleep_1(keyActionScriptInputInterface.getTime_0());
            for (local index = ::jint(keyActionScriptInputInterface.getKeyArray_0().len() - 1); (index >= 0); index--) {
                if (keyActionScriptInputInterface.isRelease_0()) {
                    inputRobotInterface.keyRelease_1(integer[index]);
                }
            }
        } else {
            for (local index = 0; (index < keyActionScriptInputInterface.getKeyArray_0().len()); index++) {
                if (keyActionScriptInputInterface.isPress_0()) {
                    inputRobotInterface.keyPress_1(integer[index]);
                }
                ::Thread.sleep_1(keyActionScriptInputInterface.getTime_0());
                if (keyActionScriptInputInterface.isRelease_0()) {
                    inputRobotInterface.keyRelease_1(integer[index]);
                }
                local timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(keyActionScriptInputInterface.getDelayBetweenKeys_0());
                local toLong = 0;
                while ((!timeHelper.isTimeTNT_0() || (toLong > 6000))) {
                    toLong += (toLong != 2147483647 ? 1 : -4294967295);
                    ::Thread.sleep_1(50);
                }
            }
        }
    }
}


