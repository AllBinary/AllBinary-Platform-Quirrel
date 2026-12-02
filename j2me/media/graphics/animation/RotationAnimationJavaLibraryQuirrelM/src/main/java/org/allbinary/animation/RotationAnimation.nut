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
// package org.allbinary.animation

::RotationAnimation <- class(::IndexedAnimation) {
    static jclassname = "RotationAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " RotationAnimationInterface ";
    frameUtil = null;
    directionUtil = null;
    angleInfo = null;
    circularIndexUtil = null;

    function initFields_RotationAnimation() {
        this.frameUtil = ::FrameUtil.getInstance_0();
        this.directionUtil = ::DirectionUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_RotationAnimation_3(angleInfo, circularIndexUtil, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_RotationAnimation();
        this.angleInfo = angleInfo;
        this.circularIndexUtil = circularIndexUtil;
        return this;
    }
    

    function nextRotationX_0() {
    }
    

    function previousRotationX_0() {
    }
    

    function nextRotation_0() {
        this.angleInfo.adjustAngle_1(this.circularIndexUtil.next_0());
    }
    

    function previousRotation_0() {
        this.angleInfo.adjustAngle_1(this.circularIndexUtil.previous_0());
    }
    

    function nextRotationZ_0() {
    }
    

    function previousRotationZ_0() {
    }
    

    function setFrame_1(index) {
        this.circularIndexUtil.setIndex_1(index);
        local newFrame = this.circularIndexUtil.getIndex_0();
        this.angleInfo.adjustAngle_1(newFrame);
    }
    

    function setFrameByDirection_1(direction) {
        local angle = this.directionUtil.getFrameAngle_1(direction);
        this.adjustFrameToAngle_1(angle);
    }
    

    function setFrameToAngle_1(angle) {
        this.adjustFrameToAngle_1(angle);
    }
    

    function adjustFrameToAngle_1(angle) {
        this.adjustFrame_1(angle.getValue_0());
    }
    

    function adjustFrame_1(angle) {
        this.setFrame_1(this.frameUtil.getFrameForAngle_2(angle, ::jint(this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())));
    }
    

    function getFrame_0() {
        return this.circularIndexUtil.getIndex_0();
    }
    

    function getSize_0() {
        return this.circularIndexUtil.getSize_0();
    }
    

    function getAngleInfoP_0() {
        return this.angleInfo;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::IndexedAnimation.toString_0.call(this)).append_1("circularIndexUtil: ").append_1(::jcall(this.circularIndexUtil, "toString_0")).append_1("angleInfo: ").append_1(::jcall(this.angleInfo, "toString_0")), "toString_0");
    }
}


