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

::InputAutomationRobotChangeEvent <- class(::JObject) {
    static jclassname = "InputAutomationRobotChangeEvent";
    static jpackage = "org.allbinary.input.automation.robot.osgi";
    static jinterfaces = " ";
    inputAutomationRobotInterfaceWrapper = null;

    function initFields_InputAutomationRobotChangeEvent() {
        this.inputAutomationRobotInterfaceWrapper = null;
    }
    

    function jinit_InputAutomationRobotChangeEvent_1(inputAutomationRobotInterfaceWrapper) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationRobotChangeEvent();
        this.setInputAutomationRobotInterfaceWrapper_1(inputAutomationRobotInterfaceWrapper);
        return this;
    }
    

    function getInputAutomationRobotInterfaceWrapper_0() {
        return this.inputAutomationRobotInterfaceWrapper;
    }
    

    function setInputAutomationRobotInterfaceWrapper_1(inputAutomationRobotInterfaceWrapper) {
        this.inputAutomationRobotInterfaceWrapper = inputAutomationRobotInterfaceWrapper;
    }
}


