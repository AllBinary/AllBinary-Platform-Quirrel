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
// package org.allbinary.input.automation.robot.osgi

::InputAutomationRobotUtil <- class(::JObject) {
    static jclassname = "InputAutomationRobotUtil";
    static jpackage = "org.allbinary.input.automation.robot.osgi";
    static jinterfaces = " ";

    function initFields_InputAutomationRobotUtil() {
    }
    

    function jinit_InputAutomationRobotUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationRobotUtil();
        return this;
    }
    

    function getChangeEvent_1(inputRobotInterface) {
        local inputAutomationRobotInterfaceWrapper = ::InputAutomationRobotInterfaceWrapper().jinit_InputAutomationRobotInterfaceWrapper_1(inputRobotInterface);
        local inputAutomationRobotChangeEvent = ::InputAutomationRobotChangeEvent().jinit_InputAutomationRobotChangeEvent_1(inputAutomationRobotInterfaceWrapper);
        return inputAutomationRobotChangeEvent;
    }
}


