/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.animation.image

::LazyImageRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "LazyImageRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    logUtil = null;
    layoutIndex = 0;
    instanceId = 0;
    animationInterfaceFactoryInterface = null;
    NULL_INDEX_ANIMATION = null;
    animation = null;
    scaleProperties = null;

    function initFields_LazyImageRotationAnimation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        this.scaleProperties = ::ScaleProperties.staticGet_instance();
    }
    function staticGet_SET_REAL_ANIMATION() {
        if (!("LazyImageRotationAnimation.SET_REAL_ANIMATION" in ::jstatic)) {
            ::jstatic["LazyImageRotationAnimation.SET_REAL_ANIMATION"] <- null;
            ::jstatic["LazyImageRotationAnimation.SET_REAL_ANIMATION"] <- "setRealAnimation";
        }
        return ::jstatic["LazyImageRotationAnimation.SET_REAL_ANIMATION"];
    }
    function staticSet_SET_REAL_ANIMATION(value) {
        ::jstatic["LazyImageRotationAnimation.SET_REAL_ANIMATION"] <- value;
        return value;
    };
    

    function jinit_LazyImageRotationAnimation_5(layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, ::AngleInfo.getInstance_1(::AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), ::CircularIndexUtil.createInstance_1(4), animationBehavior);
        this.initFields_LazyImageRotationAnimation();
        this.layoutIndex = layoutIndex;
        this.instanceId = instanceId;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        local imageCache = ::ImageCacheFactory.getInstance_0();
        imageCache.add_1(this);
        this.scaleProperties = scaleProperties;
        this.NULL_INDEX_ANIMATION = ::NullRotationAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        local jlocalouter_LazyImageRotationAnimation_ActualRotationAnimation = this; ::LazyImageRotationAnimation_ActualRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "LazyImageRotationAnimation_ActualRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    lazyImageRotationAnimation = null;
    index = 0;

    function initFields_LazyImageRotationAnimation_ActualRotationAnimation() {
                ;
                ;
    }
            

            function jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(lazyImageRotationAnimation) {
                ::RotationAnimation.jinit_RotationAnimation_3.call(this, ::AngleInfo.getInstance_1(::AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), ::CircularIndexUtil.createInstance_1(4), animationBehavior);
                this.initFields_LazyImageRotationAnimation_ActualRotationAnimation();
                this.lazyImageRotationAnimation = lazyImageRotationAnimation;
                return this;
            }
            

            function setFrame_1(index) {
                this.index = index;
            }
            

            function getFrame_0() {
                return this.index;
            }
            

            function paintXY_3(graphics, x, y) {
                try {
                    ::ImageCacheFactory.getInstance_0().insertFirst_1(this);
                    this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
                } catch (jcaught0v) {
                    local jcaught0 = ::jcatch(jcaught0v);
                    if (::jinstanceof(jcaught0, "Exception")) {
                        local e = jcaught0;
                    local logUtil = ::LogUtil.getInstance_0();
                    logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                    } else {
                        throw jcaught0;
                    }
                }
            }
            

            function paintThreedXYZ_4(graphics, x, y, z) {
                try {
                    ::ImageCacheFactory.getInstance_0().insertFirst_1(this);
                    this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
                } catch (jcaught1v) {
                    local jcaught1 = ::jcatch(jcaught1v);
                    if (::jinstanceof(jcaught1, "Exception")) {
                        local e = jcaught1;
                    local logUtil = ::LogUtil.getInstance_0();
                    logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                    } else {
                        throw jcaught1;
                    }
                }
            }
};

        this.animation = ::LazyImageRotationAnimation_ActualRotationAnimation().jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(this);
        return this;
    }
    

    function setRealAnimation_0() {
        try {
            local animation = this.animation;
            this.animationInterfaceFactoryInterface.setInitialScale_1(this.scaleProperties);
            this.animation = this.animationInterfaceFactoryInterface.getInstance_1(this.instanceId);
            this.animation.setState_1(animation);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::LazyImageRotationAnimation.staticGet_SET_REAL_ANIMATION(), e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function setScale_2(scaleX, scaleY) {
        this.animation.setScale_2(scaleX, scaleY);
    }
    

    function getAnimationBehavior_0() {
        return this.animation.getAnimationBehavior_0();
    }
    

    function set_1(gl) {
        this.animation.set_1(gl);
    }
    

    function setAlpha_1(alpha) {
        this.animation.setAlpha_1(alpha);
    }
    

    function setDx_1(dx) {
        this.animation.setDx_1(dx);
    }
    

    function setDy_1(dy) {
        this.animation.setDy_1(dy);
    }
    

    function setMaxScale_2(maxScaleX, maxScaleY) {
        this.animation.setMaxScale_2(maxScaleX, maxScaleY);
    }
    

    function nextRotation_0() {
        local rotationAnimation = (this.animation);
        rotationAnimation.nextRotation_0();
    }
    

    function previousRotation_0() {
        local rotationAnimation = (this.animation);
        rotationAnimation.previousRotation_0();
    }
    

    function nextRotationX_0() {
        local rotationAnimation = (this.animation);
        rotationAnimation.nextRotationX_0();
    }
    

    function previousRotationX_0() {
        local rotationAnimation = (this.animation);
        rotationAnimation.previousRotationX_0();
    }
    

    function nextRotationZ_0() {
        local rotationAnimation = (this.animation);
        rotationAnimation.nextRotationZ_0();
    }
    

    function previousRotationZ_0() {
        local rotationAnimation = (this.animation);
        rotationAnimation.previousRotationZ_0();
    }
    

    function changeBasicColor_1(basicColor) {
        this.animation.changeBasicColor_1(basicColor);
    }
    

    function getBasicColorP_0() {
        return this.animation.getBasicColorP_0();
    }
    

    function getChangeBasicColor_0() {
        return this.animation.getChangeBasicColor_0();
    }
    

    function getChangeColor_0() {
        return this.animation.getChangeColor_0();
    }
    

    function getColor_0() {
        return this.animation.getColor_0();
    }
    

    function getDx_0() {
        return this.animation.getDx_0();
    }
    

    function getDy_0() {
        return this.animation.getDy_0();
    }
    

    function isThreed_0() {
        return this.animation.isThreed_0();
    }
    

    function nextFrame_0() {
        this.animation.nextFrame_0();
    }
    

    function reset_0() {
        this.animation.reset_0();
    }
    

    function setFrame_1(index) {
        this.animation.setFrame_1(index);
    }
    

    function getFrame_0() {
        return this.animation.getFrame_0();
    }
    

    function getAnimationSize_0() {
        return this.animation.getAnimationSize_0();
    }
    

    function getSize_0() {
        return this.animation.getSize_0();
    }
    

    function previousFrame_0() {
        this.animation.previousFrame_0();
    }
    

    function isLastFrame_0() {
        return this.animation.isLastFrame_0();
    }
    

    function setSequence_1(sequence) {
        this.animation.setSequence_1(sequence);
    }
    

    function getSequence_0() {
        return this.animation.getSequence_0();
    }
    

    function getWidth_0() {
        return this.animation.getWidth_0();
    }
    

    function paintXY_3(graphics, x, y) {
        try {
            this.animation.paintXY_3(graphics, x, y);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        try {
            this.animation.paintThreedXYZ_4(graphics, x, y, z);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local image = this.animationInterfaceFactoryInterface.getImage_0();
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::RotationAnimation.toString_0.call(this)).append_1(commonSeps.SPACE).append_1(::jcall(image, "getName_0")).append_1(commonSeps.SPACE).appendint_1(::jint(image.getWidth_0())).append_1(commonSeps.SPACE).appendint_1(image.getHeight_0()), "toString_0");
    }
}


