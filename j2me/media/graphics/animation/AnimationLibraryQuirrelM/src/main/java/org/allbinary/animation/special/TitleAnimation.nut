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
// package org.allbinary.animation.special

::TitleAnimation <- class(::SpecialAnimation) {
    static jclassname = "TitleAnimation";
    static jpackage = "org.allbinary.animation.special";
    static jinterfaces = " ";
    systemWrapper = null;
    deltaX = 0.0;
    deltaY = 0.0;
    deltaZ = 0.0;
    basicColorArray = null;
    dxArray = null;
    dyArray = null;
    widthP = 0;
    animationInterfaceArray = null;
    sizeP = 0;
    y = 0;
    lastFrameStartTime = 0;
    displayInfoSingleton = null;
    CLEAR_COLOR = null;

    function initFields_TitleAnimation() {
        this.systemWrapper = ::ABSystemWrapper.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.CLEAR_COLOR = ::BasicColorFactory.getInstance_0().CLEAR_COLOR;
    }
    

    function createAnimation_6(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width) {
        return ::TitleAnimation().jinit_TitleAnimation_7(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, ::IndexedAnimationBehavior().jinit_IndexedAnimationBehavior_2(1, 250));
    }
    

    function jinit_TitleAnimation_7(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, animationBehavior) {
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, animationBehavior);
        this.initFields_TitleAnimation();
        this.lastFrameStartTime = this.systemWrapper.currentTimeMillis_0();
        this.animationInterfaceArray = animationInterfaceArray;
        this.sizeP = this.animationInterfaceArray.len();
        this.basicColorArray = basicColorArray;
        this.dxArray = dxArray;
        this.dyArray = dyArray;
        this.y = y;
        this.widthP = width;
        this.reset_0();
        return this;
    }
    

    function nextFrame_0() {
        local currentTime = this.systemWrapper.currentTimeMillis_0();
        local totalTimeElapsed = (currentTime - this.lastFrameStartTime);
        local indexedAnimationBehavior = this.getAnimationBehavior_0();
        if ((totalTimeElapsed > indexedAnimationBehavior.frameDelayTime)) {
            this.previousFrame_0();
            this.lastFrameStartTime = currentTime;
        }
        if ((this.animationInterfaceArray[0].getFrame_0() == 0)) {
            indexedAnimationBehavior.loopIndex += (indexedAnimationBehavior.loopIndex != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function isComplete_0() {
        local indexedAnimationBehavior = this.getAnimationBehavior_0();
        if ((((indexedAnimationBehavior.loopTotal == ::jint(-1)) || (indexedAnimationBehavior.loopIndex < indexedAnimationBehavior.loopTotal)) || (this.getFrame_0() != 0))) {
            return false;
        } else {
            return true;
        }
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function getSize_0() {
        return this.animationInterfaceArray[0].getSize_0();
    }
    

    function getFrame_0() {
        return this.animationInterfaceArray[0].getFrame_0();
    }
    

    function setFrame_1(frame) {
        for (local index = 0; (index < this.sizeP); index++) {
            this.animationInterfaceArray[index].setFrame_1(frame);
        }
    }
    

    function setLastFrame_0() {
        this.setFrame_1(::jint(this.getSize_0() - 1));
    }
    

    function reset_0() {
        this.setLastFrame_0();
        local indexedAnimationBehavior = (this.getAnimationBehavior_0());
        indexedAnimationBehavior.reset_0();
    }
    

    function previousFrame_0() {
        for (local index = 0; (index < this.sizeP); index++) {
            this.animationInterfaceArray[index].previousFrame_0();
        }
    }
    

    function paintFrameXY_4(graphics, frame, x, y) {
        this.setFrame_1(frame);
        this.paintXY_3(graphics, x, y);
    }
    

    function paintXY_3(graphics, ax, ay) {
        local x = 0;
        if ((this.widthP != ::Integer.staticGet_MIN_VALUE())) {
            x = (((::jint(this.displayInfoSingleton.getLastWidth_0() - this.widthP)) / 2));
        }
        local deltaX = 0;
        local deltaY = 0;
        for (local index = 0; (index < this.sizeP); index++) {
            deltaX = ::jint(this.dxArray[index] + x);
            deltaY = ::jint(this.dyArray[index] + this.y);
            if ((this.basicColorArray[index] != this.CLEAR_COLOR)) {
                this.basicSetColorUtil.setBasicColorP_2(graphics, this.basicColorArray[index]);
            }
            this.animationInterfaceArray[index].paintXY_3(graphics, deltaX, deltaY);
        }
    }
}


