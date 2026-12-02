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

::NullInputRobot <- class(::AbstractInputRobot) {
    static jclassname = "NullInputRobot";
    static jpackage = "org.allbinary.input.automation.robot";
    static jinterfaces = " InputRobotInterface ";
    logUtil = null;

    function initFields_NullInputRobot() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_LIBRARY_NAME() {
        if (!("NullInputRobot.LIBRARY_NAME" in ::jstatic)) {
            ::jstatic["NullInputRobot.LIBRARY_NAME"] <- null;
            ::jstatic["NullInputRobot.LIBRARY_NAME"] <- "null";
        }
        return ::jstatic["NullInputRobot.LIBRARY_NAME"];
    }
    function staticSet_LIBRARY_NAME(value) {
        ::jstatic["NullInputRobot.LIBRARY_NAME"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("NullInputRobot.NAME" in ::jstatic)) {
            ::jstatic["NullInputRobot.NAME"] <- null;
            ::jstatic["NullInputRobot.NAME"] <- "NULL";
        }
        return ::jstatic["NullInputRobot.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["NullInputRobot.NAME"] <- value;
        return value;
    };
    

    function jinit_NullInputRobot_0() {
        ::AbstractInputRobot.jinit_AbstractInputRobot_1.call(this, null);
        this.initFields_NullInputRobot();
        return this;
    }
    

    function getName_0() {
        return ::NullInputRobot.staticGet_NAME();
    }
    

    function getHelpSet_0() {
        return null;
    }
    

    function getMousePoint_0() {
        return ::PointFactory.getInstance_2(0, 0);
    }
    

    function keyPress_1(keycode) {
        this.logUtil.putF_3(("KeyCode: " + ::jstr(keycode)), this, "keyPress");
    }
    

    function keyRelease_1(keycode) {
        this.logUtil.putF_3(("KeyCode: " + ::jstr(keycode)), this, "keyRelease");
    }
    

    function mouseMove_2(x, y) {
        this.logUtil.putF_3(((("X: " + ::jstr(x)) + " Y: ") + ::jstr(y)), this, "mouseMove");
    }
    

    function mousePress_1(buttons) {
        this.logUtil.putF_3(("Buttons: " + ::jstr(buttons)), this, "mousePress");
    }
    

    function mouseRelease_1(buttons) {
        this.logUtil.putF_3(("Buttons: " + ::jstr(buttons)), this, "mouseRelease");
    }
    

    function createScreenCapture_1(screenRect) {
        return null;
    }
    

    function delay_1(ms) {
    }
    

    function getAutoDelay_0() {
        return ::jint(-1);
    }
    

    function getPixelColor_2(x, y) {
        return null;
    }
    

    function isAutoWaitForIdle_0() {
        return false;
    }
    

    function mouseWheel_1(wheelAmt) {
    }
    

    function setAutoDelay_1(ms) {
    }
    

    function setAutoWaitForIdle_1(isOn) {
    }
    

    function toString_0() {
        return "DirectXWindowsInputRobot";
    }
    

    function waitForIdle_0() {
    }
    

    function mouseMove_1(point) {
        ::AbstractInputRobot.mouseMove_1.call(this, point);
    }
    

    function mouseMoveToTarget_1(rectangle) {
        ::AbstractInputRobot.mouseMoveToTarget_1.call(this, rectangle);
    }
    

    function mouseMoveToTarget_3(rectangle, x, y) {
        ::AbstractInputRobot.mouseMoveToTarget_3.call(this, rectangle, x, y);
    }
}


