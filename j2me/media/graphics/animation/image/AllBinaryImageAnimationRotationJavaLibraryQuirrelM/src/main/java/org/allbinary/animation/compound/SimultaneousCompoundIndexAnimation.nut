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

::SimultaneousCompoundIndexAnimation <- class(::IndexedAnimation) {
    static jclassname = "SimultaneousCompoundIndexAnimation";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " ";
    animationInterfaceArray = null;

    function initFields_SimultaneousCompoundIndexAnimation() {
        ;
    }
    

    function jinit_SimultaneousCompoundIndexAnimation_2(animationInterfaceArray, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_SimultaneousCompoundIndexAnimation();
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
    

    function set_1(gl) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].set_1(gl);
        }
    }
    

    function getAnimationInterfaceArray_0() {
        return this.animationInterfaceArray;
    }
    

    function setAnimationInterfaceArray_1(animationInterfaceArray) {
        this.animationInterfaceArray = animationInterfaceArray;
    }
}


