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
// package bundle.input.automation.robot

::InputAutomationRobotService <- class(::JObject) {
    static jclassname = "InputAutomationRobotService";
    static jpackage = "bundle.input.automation.robot";
    static jinterfaces = " InputAutomationRobotServiceInterface ";
    inputRobotInterfaceArray = null;

    function initFields_InputAutomationRobotService() {
        this.inputRobotInterfaceArray = null;
    }
    

    function jinit_InputAutomationRobotService_1(inputRobotInterfaceArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationRobotService();
        this.setInputRobotInterfaceArray_1(inputRobotInterfaceArray);
        return this;
    }
    

    function getInputRobotInterfaceArray_0() {
        return this.inputRobotInterfaceArray;
    }
    

    function setInputRobotInterfaceArray_1(inputRobotInterfaceArray) {
        this.inputRobotInterfaceArray = inputRobotInterfaceArray;
    }
}


