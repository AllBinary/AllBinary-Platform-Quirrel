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

::InputAutomationRobotServiceConsumer <- class(::InputAutomationServiceConsumer) {
    static jclassname = "InputAutomationRobotServiceConsumer";
    static jpackage = "org.allbinary.input.automation.robot.osgi";
    static jinterfaces = " ";

    function initFields_InputAutomationRobotServiceConsumer() {
    }
    

    function jinit_InputAutomationRobotServiceConsumer_1(bundleContext) {
        ::InputAutomationServiceConsumer.jinit_InputAutomationServiceConsumer_3.call(this, ::jcall("bundle.input.automation.robot.InputAutomationRobotServiceInterface", "getName_0"), bundleContext, ::InputAutomationRobotOSGIServiceVisitor().jinit_InputAutomationRobotOSGIServiceVisitor_0());
        this.initFields_InputAutomationRobotServiceConsumer();
        return this;
    }
}


