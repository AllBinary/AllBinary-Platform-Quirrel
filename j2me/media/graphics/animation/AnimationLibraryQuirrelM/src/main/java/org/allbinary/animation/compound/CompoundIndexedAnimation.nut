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

::CompoundIndexedAnimation <- class(::IndexedAnimation) {
    static jclassname = "CompoundIndexedAnimation";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " CompoundAnimationInterface ";
    circularIndexUtil = null;
    animationInterfaceArray = null;

    function initFields_CompoundIndexedAnimation() {
        ;
        ;
    }
    

    function jinit_CompoundIndexedAnimation_2(animationInterfaceArray, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_CompoundIndexedAnimation();
        this.animationInterfaceArray = animationInterfaceArray;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.animationInterfaceArray.len());
        return this;
    }
    

    function setFrame_1(index) {
        local indexedAnimation = this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()];
        indexedAnimation.setFrame_1(index);
    }
    

    function getFrame_0() {
        local indexedAnimation = this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()];
        return indexedAnimation.getFrame_0();
    }
    

    function getSize_0() {
        local indexedAnimation = this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()];
        return indexedAnimation.getSize_0();
    }
    

    function previousFrame_0() {
        local indexedAnimation = this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()];
        indexedAnimation.previousFrame_0();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function nextFrame_0() {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex_0()].nextFrame_0();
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


