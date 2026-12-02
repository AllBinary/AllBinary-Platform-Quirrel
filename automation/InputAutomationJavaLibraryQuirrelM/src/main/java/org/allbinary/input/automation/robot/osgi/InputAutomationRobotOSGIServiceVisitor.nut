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

::InputAutomationRobotOSGIServiceVisitor <- class(::JObject) {
    static jclassname = "InputAutomationRobotOSGIServiceVisitor";
    static jpackage = "org.allbinary.input.automation.robot.osgi";
    static jinterfaces = " OSGIServiceVisitorInterface ";
    logUtil = null;
    commonStrings = null;

    function initFields_InputAutomationRobotOSGIServiceVisitor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_InputAutomationRobotOSGIServiceVisitor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationRobotOSGIServiceVisitor();
        return this;
    }
    

    // jquirrel overload: Any
    function visit_1_jo1(anyType) {
        return this.visit_1(anyType);
    }
    

    // jquirrel overload: OSGIServiceInterface
    function visit_1_jo2(osgiServiceInterface) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "visit");
            local inputAutomationRobotServiceInterface = osgiServiceInterface;
            local inputRobotInterfaceArray = inputAutomationRobotServiceInterface.getInputRobotInterfaceArray_0();
            for (local index = 0; (index < inputRobotInterfaceArray.len()); index++) {
                this.logUtil.putF_3(("Adding: " + ::jcall(inputRobotInterfaceArray[index], "getName_0")), this, "visit");
                ::InputRobotFactory.getInstance_0().add_1(inputRobotInterfaceArray[index]);
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "visit", e);
            return false;
            } else {
                throw jcaught0;
            }
        }
    }

    // Quirrel: Java overloads of visit_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function visit_1(jarg0) {
        if (::jquirreloverload([jarg0], "Any")) return this.visit_1_jo1(jarg0);
        return this.visit_1_jo2(jarg0);
    }
}


