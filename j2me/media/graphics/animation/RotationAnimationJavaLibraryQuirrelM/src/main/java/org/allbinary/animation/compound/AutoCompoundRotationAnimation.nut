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
// package org.allbinary.animation.compound

::AutoCompoundRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "AutoCompoundRotationAnimation";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " CompoundAnimationInterface ";
    animationInterfaceArray = null;

    function initFields_AutoCompoundRotationAnimation() {
        ;
    }
    

    function jinit_AutoCompoundRotationAnimation_2(animationInterfaceArray, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, ::AngleInfo.getInstance_1(::AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), ::CircularIndexUtil.createInstance_1(4), animationBehavior);
        this.initFields_AutoCompoundRotationAnimation();
        this.animationInterfaceArray = animationInterfaceArray;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.animationInterfaceArray.len());
        return this;
    }
    

    function setFrame_1(index) {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].setFrame_1(index);
    }
    

    function getFrame_0() {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].getFrame_0();
    }
    

    function getAnimationSize_0() {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].getAnimationSize_0();
    }
    

    function getSize_0() {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].getSize_0();
    }
    

    function previousFrame_0() {
        this.circularIndexUtil.previous_0();
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].previousFrame_0();
    }
    

    function nextFrame_0() {
        this.circularIndexUtil.next_0();
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].nextFrame_0();
    }
    

    function previousRotation_0() {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].previousRotation_0();
    }
    

    function nextRotation_0() {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].nextRotation_0();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].paintXY_3(graphics, x, y);
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].paintThreedXYZ_4(graphics, x, y, z);
    }
    

    function getCurrentAnimation_0() {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()];
    }
    

    function nextAnimation_0() {
        local frame = this.getFrame_0();
        this.circularIndexUtil.next_0();
        this.setFrame_1(frame);
    }
    

    function previousAnimation_0() {
        local frame = this.getFrame_0();
        this.circularIndexUtil.previous_0();
        this.setFrame_1(frame);
    }
    

    function setAnimation_1(index) {
        local frame = this.getFrame_0();
        this.circularIndexUtil.setIndex_1(index);
        this.setFrame_1(frame);
    }
    

    function setFrameByDirection_1(direction) {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].setFrameByDirection_1(direction);
    }
    

    function setFrameToAngle_1(angle) {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].setFrameToAngle_1(angle);
    }
    

    function adjustFrameToAngle_1(newAngle) {
        this.adjustFrame_1(newAngle.getValue_0());
    }
    

    function adjustFrame_1(angle) {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].adjustFrame_1(angle);
    }
    

    function getAngleInfoP_0() {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].getAngleInfoP_0();
    }
    

    function getAnimationInterfaceArray_0() {
        return this.animationInterfaceArray;
    }
    

    function setAnimationInterfaceArray_1(animationInterfaceArray) {
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    function set_1(gl) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].set_1(gl);
        }
    }
}


