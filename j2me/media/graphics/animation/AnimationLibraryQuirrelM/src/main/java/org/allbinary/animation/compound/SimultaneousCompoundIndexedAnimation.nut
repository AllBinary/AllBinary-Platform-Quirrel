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

::SimultaneousCompoundIndexedAnimation <- class(::IndexedAnimation) {
    static jclassname = "SimultaneousCompoundIndexedAnimation";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " ";
    animationInterfaceArray = null;

    function initFields_SimultaneousCompoundIndexedAnimation() {
        ;
    }
    

    function jinit_SimultaneousCompoundIndexedAnimation_2(animationInterfaceArray, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_SimultaneousCompoundIndexedAnimation();
        this.animationInterfaceArray = animationInterfaceArray;
        return this;
    }
    

    function setFrame_1(frameIndex) {
        local indexedAnimation = null;
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            indexedAnimation = this.animationInterfaceArray[index];
            indexedAnimation.setFrame_1(frameIndex);
        }
    }
    

    function getFrame_0() {
        local indexedAnimation = this.animationInterfaceArray[0];
        return indexedAnimation.getFrame_0();
    }
    

    function getSize_0() {
        local indexedAnimation = this.animationInterfaceArray[0];
        return indexedAnimation.getSize_0();
    }
    

    function previousFrame_0() {
        local indexedAnimation = null;
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            indexedAnimation = this.animationInterfaceArray[index];
            indexedAnimation.previousFrame_0();
        }
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function nextFrame_0() {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].nextFrame_0();
        }
    }
    

    function paintXY_3(graphics, x, y) {
        local size = this.animationInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            this.animationInterfaceArray[index].paintXY_3(graphics, x, y);
        }
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        local size = this.animationInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            this.animationInterfaceArray[index].paintThreedXYZ_4(graphics, x, y, z);
        }
    }
    

    function getAnimationInterfaceArray_0() {
        return this.animationInterfaceArray;
    }
    

    function setAnimationInterfaceArray_1(animationInterfaceArray) {
        this.animationInterfaceArray = animationInterfaceArray;
    }
}


