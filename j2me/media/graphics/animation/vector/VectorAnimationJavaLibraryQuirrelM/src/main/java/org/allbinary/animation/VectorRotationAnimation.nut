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

::VectorRotationAnimation <- class(::VectorBaseRotationAnimation) {
    static jclassname = "VectorRotationAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_VectorRotationAnimation() {
    }
    

    function jinit_VectorRotationAnimation_3(currentPoints, basicColor, animationBehavior) {
        ::VectorBaseRotationAnimation.jinit_VectorBaseRotationAnimation_4.call(this, ::AngleInfo.getInstance_1(::jshort((::jint(::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE) / currentPoints.len())))), currentPoints, basicColor, animationBehavior);
        this.initFields_VectorRotationAnimation();
        this.angleInfo.adjustAngle_1(this.getFrame_0());
        return this;
    }
    

    function setFrameByDirection_1(direction) {
        local angle = this.directionUtil.getFrameAngle_1(direction);
        this.adjustFrameToAngle_1(angle);
    }
    

    function setFrameToAngle_1(angle) {
        this.adjustFrameToAngle_1(angle);
    }
    

    function setFrame_1(index) {
        ::VectorBaseRotationAnimation.setFrame_1.call(this, index);
        this.angleInfo.adjustAngle_1(this.getFrame_0());
    }
    

    function adjustFrame_1(newAngle) {
        this.setFrame_1(this.frameUtil.getFrameForAngle_2(newAngle, ::jint(this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())));
    }
    

    function adjustFrameToAngle_1(newAngle) {
        this.adjustFrame_1(newAngle.getValue_0());
    }
}


