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

::NullRotationAnimation2 <- class(::NullRotationAnimation) {
    static jclassname = "NullRotationAnimation2";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_NullRotationAnimation2() {
    }
    

    function jinit_NullRotationAnimation2_0() {
        ::NullRotationAnimation.jinit_NullRotationAnimation_3.call(this, ::AngleInfo.getInstance_1(::AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), ::CircularIndexUtil.createInstance_1(4), ::IndexedAnimationBehavior().jinit_IndexedAnimationBehavior_2(1, 250));
        this.initFields_NullRotationAnimation2();
        return this;
    }
    

    function paintXY_3(graphics, x, y) {
    }
}


