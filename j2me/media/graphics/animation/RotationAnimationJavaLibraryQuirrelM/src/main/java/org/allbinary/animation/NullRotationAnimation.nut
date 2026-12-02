// Generated Code Do Not Modify
// package org.allbinary.animation

::NullRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "NullRotationAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_NullRotationAnimation() {
    }
    

    function createTotalAngle_3(angleInfo, totalAngle, animationBehavior) {
        return ::NullRotationAnimation().jinit_NullRotationAnimation_3(angleInfo, ::CircularIndexUtil.createInstance_1(::jint(totalAngle / angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), animationBehavior);
    }
    

    function createQuarter_1(animationBehavior) {
        return ::NullRotationAnimation().jinit_NullRotationAnimation_3(::AngleInfo.getInstance_1(::AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), ::CircularIndexUtil.createInstance_1(4), animationBehavior);
    }
    

    function jinit_NullRotationAnimation_3(angleInfo, circularIndexUtil, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, angleInfo, circularIndexUtil, animationBehavior);
        this.initFields_NullRotationAnimation();
        return this;
    }
    

    function getAnimationSize_0() {
        return 0;
    }
}


