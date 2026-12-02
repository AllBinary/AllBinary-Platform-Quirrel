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
// package org.allbinary.input.automation

::AbstractInputRobot <- class(::JObject) {
    static jclassname = "AbstractInputRobot";
    static jpackage = "org.allbinary.input.automation";
    static jinterfaces = " ";
    logUtil = null;
    helpSet = null;

    function initFields_AbstractInputRobot() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.helpSet = null;
    }
    

    function jinit_AbstractInputRobot_1(helpSet) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbstractInputRobot();
        this.setHelpSet_1(helpSet);
        return this;
    }
    

    function getHelpSet_0() {
        return this.helpSet;
    }
    

    function mouseMove_1(point) {
        this.mouseMove_2(point.x, point.y);
        this.logUtil.putF_3(((("Moved Mouse To: x: " + ::jstr(point.x)) + " y: ") + ::jstr(point.y)), this, "moveMouse");
    }
    

    function mouseMoveToTarget_3(rectangle, x, y) {
        local point = ::PointHelper.getCenterPoint_1(rectangle);
        this.mouseMove_2((point.x + x), (point.y + y));
        this.logUtil.putF_3(((((("Moved Mouse To: x: " + ::jstr(point.x)) + " y: ") + ::jstr(point.y)) + " in the middle of: ") + ::jstr(rectangle)), this, "moveMouseToTarget");
    }
    

    function mouseMoveToTarget_1(rectangle) {
        this.mouseMoveToTarget_3(rectangle, 0, 0);
    }
    

    function mouseMove_2(x, y) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setHelpSet_1(helpSet) {
        this.helpSet = helpSet;
    }
}


