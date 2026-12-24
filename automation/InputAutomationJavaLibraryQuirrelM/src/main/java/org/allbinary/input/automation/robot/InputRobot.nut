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
// package org.allbinary.input.automation.robot

::InputRobot <- class(::JObject) {
    static jclassname = "InputRobot";
    static jpackage = "org.allbinary.input.automation.robot";
    static jinterfaces = " InputRobotInterface ";
    logUtil = null;
    robot = null;

    function initFields_InputRobot() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    function staticGet_NAME() {
        if (!("InputRobot.NAME" in ::jstatic)) {
            ::jstatic["InputRobot.NAME"] <- null;
            ::jstatic["InputRobot.NAME"] <- "Java Robot";
        }
        return ::jstatic["InputRobot.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["InputRobot.NAME"] <- value;
        return value;
    };
    

    function jinit_InputRobot_1(graphicsDevice) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputRobot();
        this.robot = ::Robot().jinit_Robot_1(graphicsDevice);
        return this;
    }
    

    function getName_0() {
        return ::InputRobot.staticGet_NAME();
    }
    

    function getHelpSet_0() {
        return null;
    }
    

    function getMousePoint_0() {
        local point = ::MouseInfo.getPointerInfo_0().getLocation_0();
        return point;
    }
    

    function mouseMoveToTarget_3(rectangle, x, y) {
        local point = ::PointHelper.getCenterPoint_1(rectangle);
        this.robot.mouseMove_2(::jint(point.x + x), ::jint(point.y + y));
        local message = ::jcall(::StringMaker().jinit_StringMaker_0().append_1("Moved Mouse To: x: ").appendint_1(point.x).append_1(" y: ").appendint_1(point.y).append_1(" in the middle of: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", rectangle)), "toString_0");
        this.logUtil.putF_3(message, this, "moveMouseToTarget");
    }
    

    function mouseMove_1(point) {
        this.mouseMove_2(point.x, point.y);
    }
    

    // jquirrel overload: int int
    function mouseMove_2_jo1(x, y) {
        this.robot.mouseMove_2(x, y);
        local message = ::jcall(::StringMaker().jinit_StringMaker_0().append_1("Moved Mouse To: x: ").appendint_1(x).append_1(" y: ").appendint_1(y), "toString_0");
        this.logUtil.putF_3(message, this, "moveMouse");
    }
    

    function mouseMoveToTarget_1(rectangle) {
        this.mouseMoveToTarget_3(rectangle, 0, 0);
    }
    

    function createScreenCapture_1(screenRect) {
        return this.robot.createScreenCapture_1(screenRect);
    }
    

    function delay_1(ms) {
        this.robot.delay_1(ms);
    }
    

    function getAutoDelay_0() {
        return this.robot.getAutoDelay_0();
    }
    

    function getPixelColor_2(x, y) {
        return this.robot.getPixelColor_2(x, y);
    }
    

    function isAutoWaitForIdle_0() {
        return this.robot.isAutoWaitForIdle_0();
    }
    

    function keyPress_1(keycode) {
        this.robot.keyPress_1(keycode);
    }
    

    function keyRelease_1(keycode) {
        this.robot.keyRelease_1(keycode);
    }
    

    // jquirrel overload: Integer Integer
    function mouseMove_2_jo2(x, y) {
        this.robot.mouseMove_2(x, y);
    }

    // Quirrel: Java overloads of mouseMove_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function mouseMove_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "int int")) return this.mouseMove_2_jo1(jarg0, jarg1);
        return this.mouseMove_2_jo2(jarg0, jarg1);
    }
    

    function mousePress_1(buttons) {
        this.robot.mousePress_1(buttons);
    }
    

    function mouseRelease_1(buttons) {
        this.robot.mouseRelease_1(buttons);
    }
    

    function mouseWheel_1(wheelAmt) {
        this.robot.mouseWheel_1(wheelAmt);
    }
    

    function setAutoDelay_1(ms) {
        this.robot.setAutoDelay_1(ms);
    }
    

    function setAutoWaitForIdle_1(isOn) {
        this.robot.setAutoWaitForIdle_1(isOn);
    }
    

    function toString_0() {
        return ::jcall(this.robot, "toString_0");
    }
    

    function waitForIdle_0() {
        this.robot.waitForIdle_0();
    }
    

    function on_0() {
    }
    

    function off_0() {
    }
}


