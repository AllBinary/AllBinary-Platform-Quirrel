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

::SimultaneousCompoundRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "SimultaneousCompoundRotationAnimation";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " ";
    animationInterfaceArray = null;

    function initFields_SimultaneousCompoundRotationAnimation() {
        ;
    }
    

    function jinit_SimultaneousCompoundRotationAnimation_2(animationInterfaceArray, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, ::AngleInfo.getInstance_1(::AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), ::CircularIndexUtil.createInstance_1(4), animationBehavior);
        this.initFields_SimultaneousCompoundRotationAnimation();
        this.animationInterfaceArray = animationInterfaceArray;
        return this;
    }
    

    function setFrame_1(frameIndex) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].setFrame_1(frameIndex);
        }
    }
    

    function getFrame_0() {
        return this.animationInterfaceArray[0].getFrame_0();
    }
    

    function getAnimationSize_0() {
        return this.animationInterfaceArray[0].getAnimationSize_0();
    }
    

    function getSize_0() {
        return this.animationInterfaceArray[0].getSize_0();
    }
    

    function previousFrame_0() {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].previousFrame_0();
        }
    }
    

    function nextFrame_0() {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].nextFrame_0();
        }
    }
    

    function previousRotation_0() {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].previousRotation_0();
        }
    }
    

    function nextRotation_0() {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].nextRotation_0();
        }
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function paintXY_3(graphics, x, y) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].paintXY_3(graphics, x, y);
        }
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].paintThreedXYZ_4(graphics, x, y, z);
        }
    }
    

    function setFrameByDirection_1(direction) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].setFrameByDirection_1(direction);
        }
    }
    

    function setFrameToAngle_1(angle) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].setFrameToAngle_1(angle);
        }
    }
    

    function adjustFrameToAngle_1(newAngle) {
        this.adjustFrame_1(newAngle.getValue_0());
    }
    

    function adjustFrame_1(angle) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].adjustFrame_1(angle);
        }
    }
    

    function getAngleInfoP_0() {
        return this.animationInterfaceArray[0].getAngleInfoP_0();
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


