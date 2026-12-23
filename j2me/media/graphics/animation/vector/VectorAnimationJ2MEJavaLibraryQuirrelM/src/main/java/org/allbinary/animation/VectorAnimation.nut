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

::VectorAnimation <- class(::IndexedAnimation) {
    static jclassname = "VectorAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " VectorAnimationInterface ";
    currentPoints = null;
    circularIndexUtil = null;

    function initFields_VectorAnimation() {
        this.currentPoints = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(0);
    }
    

    function createVectorAnimation_3(currentPoints2, basicColor, animationBehavior) {
        local currentPoints = ::jnewarray3(1, currentPoints2.len(), 2, 0);
        local size = currentPoints2.len();
        for (local index = 0; (index < size); index++) {
            currentPoints[0][index][0] = currentPoints2[index][0];
            currentPoints[0][index][1] = currentPoints2[index][1];
        }
        return ::VectorAnimation().jinit_VectorAnimation_3(currentPoints, basicColor, animationBehavior);
    }
    

    function jinit_VectorAnimation_3(currentPoints, basicColor, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_VectorAnimation();
        this.setPoints_1(currentPoints);
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        local changed = false;
        if (((this.getBasicColorP_0() == null) || (::jcall(this.getBasicColorP_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            changed = true;
        }
        ::IndexedAnimation.setBasicColorP_1.call(this, basicColor);
        if (changed) {
            this.updateModifiers_0();
        }
    }
    

    function changeBasicColor_1(basicColor) {
        local changed = false;
        if (((this.getChangeBasicColor_0() == null) || (::jcall(this.getChangeBasicColor_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            changed = true;
        }
        ::IndexedAnimation.changeBasicColor_1.call(this, basicColor);
        if (changed) {
            this.updateModifiers_0();
        }
    }
    

    function setAlpha_1(alpha) {
        local changed = false;
        if ((this.alphaP != alpha)) {
            changed = true;
        }
        ::IndexedAnimation.setAlpha_1.call(this, alpha);
        if (changed) {
            this.updateModifiers_0();
        }
    }
    

    function setScale_2(scaleX, scaleY) {
    }
    

    function setMaxScale_2(maxScaleX, maxScaleY) {
    }
    

    function updateModifiers_0() {
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function getSize_0() {
        return this.currentPoints.len();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function nextFrame_0() {
        this.circularIndexUtil.next_0();
    }
    

    function previousFrame_0() {
        this.circularIndexUtil.previous_0();
    }
    

    function paintVectors_3(graphics, x, y) {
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
    

    function paintXY_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.basicColor);
        this.paintVectors_3(graphics, x, y);
    }
    

    function getFrame_0() {
        return this.circularIndexUtil.getIndex_0();
    }
    

    function setFrame_1(index) {
        this.circularIndexUtil.setIndex_1(index);
    }
    

    function getPoints_1(frame) {
        return this.currentPoints[frame];
    }
    

    function setPoints_1(currentPoints) {
        this.currentPoints = currentPoints;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(currentPoints.len());
    }
    

    function getBasicColorP_0() {
        return ::IndexedAnimation.getBasicColorP_0.call(this);
    }
}


