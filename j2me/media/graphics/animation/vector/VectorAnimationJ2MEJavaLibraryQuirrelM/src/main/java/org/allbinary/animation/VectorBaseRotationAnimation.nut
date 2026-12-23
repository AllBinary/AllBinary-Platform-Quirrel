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

::VectorBaseRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "VectorBaseRotationAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " VectorAnimationInterface ";
    currentPoints = null;

    function initFields_VectorBaseRotationAnimation() {
        this.currentPoints = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY;
    }
    

    function jinit_VectorBaseRotationAnimation_4(angleInfo, currentPoints, basicColor, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, angleInfo, ::CircularIndexUtil.createInstance_1(::jint(360 / ::jint(angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))), animationBehavior);
        this.initFields_VectorBaseRotationAnimation();
        this.setPoints_1(currentPoints);
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function getFrame_0() {
        return this.circularIndexUtil.getIndex_0();
    }
    

    function setFrame_1(index) {
        this.circularIndexUtil.setIndex_1(index);
    }
    

    function nextFrame_0() {
        this.circularIndexUtil.next_0();
    }
    

    function previousFrame_0() {
        this.circularIndexUtil.previous_0();
    }
    

    function getSize_0() {
        return this.currentPoints.len();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.basicColor);
        try {
            local nextPointX = 0;
            local nextPointY = 0;
            local nextPoint = null;
            local point = null;
            local currentPointsFrame = this.currentPoints[this.circularIndexUtil.getIndex_0()];
            local size = currentPointsFrame.len();
            local index = ::jint(size - 2);
            while (((--index == -2147483649 ? (index += 4294967296) : index) >= 0)) {
                nextPoint = currentPointsFrame[index];
                point = currentPointsFrame[::jint(index + 1)];
                nextPointX = nextPoint[0];
                nextPointY = nextPoint[1];
                if ((nextPointX != 1000)) {
                    graphics.drawLine_4(::jint(point[0] + x), ::jint(point[1] + y), ::jint(nextPointX + x), ::jint(nextPointY + y));
                } else {
                    index -= (index != -2147483648 ? 1 : -4294967295);
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "paintVectors", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getPoints_1(frame) {
        return this.currentPoints[frame];
    }
    

    function setPoints_1(currentPoints) {
        this.currentPoints = currentPoints;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.currentPoints.len());
    }
    

    function getBasicColorP_0() {
        return ::RotationAnimation.getBasicColorP_0.call(this);
    }
    

    function setBasicColorP_1(basicColor) {
        ::RotationAnimation.setBasicColorP_1.call(this, basicColor);
    }
}


