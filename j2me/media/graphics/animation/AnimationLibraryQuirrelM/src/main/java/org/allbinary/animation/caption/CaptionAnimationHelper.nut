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
// package org.allbinary.animation.caption

::CaptionAnimationHelper <- class(::CaptionAnimationHelperBase) {
    static jclassname = "CaptionAnimationHelper";
    static jpackage = "org.allbinary.animation.caption";
    static jinterfaces = " ";
    timeHelper = null;
    textAnimation = null;
    captionAnimation = null;
    animation = null;

    function initFields_CaptionAnimationHelper() {
        this.timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(620);
        this.textAnimation = ::TextAnimation().jinit_TextAnimation_2(::StringUtil.getInstance_0().EMPTY_STRING, ::AnimationBehavior.getInstance_0());
        ;
        this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
    }
    

    function jinit_CaptionAnimationHelper_5(captionAnimation, captionDx, captionDy, dx, dy) {
        ::CaptionAnimationHelperBase.jinit_CaptionAnimationHelperBase_0.call(this);
        this.initFields_CaptionAnimationHelper();
        this.captionAnimation = ::CaptionAnimation().jinit_CaptionAnimation_6(captionAnimation, this.textAnimation, captionDx, captionDy, dx, dy);
        return this;
    }
    

    function isShowing_0() {
        if ((this.animation == this.captionAnimation)) {
            return true;
        } else {
            return false;
        }
    }
    

    function tick_0() {
        if (this.timeHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
            this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        }
    }
    

    function update_2(message, basicColor) {
        this.textAnimation.setBasicColorP_1(basicColor);
        this.textAnimation.setText_1(message);
        this.animation = this.captionAnimation;
        this.timeHelper.setStartTimeTNT_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.animation.paintXY_3(graphics, x, y);
    }
}


