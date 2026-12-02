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

::InputAutomationRobotInterfaceWrapper <- class(::JObject) {
    static jclassname = "InputAutomationRobotInterfaceWrapper";
    static jpackage = "org.allbinary.input.automation.robot.osgi";
    static jinterfaces = " ";
    inputRobotInterface = null;

    function initFields_InputAutomationRobotInterfaceWrapper() {
        this.inputRobotInterface = null;
    }
    

    function jinit_InputAutomationRobotInterfaceWrapper_1(inputRobotInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationRobotInterfaceWrapper();
        this.setInputRobotInterface_1(inputRobotInterface);
        return this;
    }
    

    function getInputRobotInterface_0() {
        return this.inputRobotInterface;
    }
    

    function setInputRobotInterface_1(inputRobotInterface) {
        this.inputRobotInterface = inputRobotInterface;
    }
}


