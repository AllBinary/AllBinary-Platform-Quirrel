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
// package org.allbinary.animation.image

::VectorToImageArrayRotationAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "VectorToImageArrayRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageArray = null;
    angleIncrement = 0;

    function initFields_VectorToImageArrayRotationAnimationFactory() {
        this.imageArray = ::NullImage.staticGet_NULL_IMAGE_ARRAY();
        this.angleIncrement = 0;
    }
    

    function jinit_VectorToImageArrayRotationAnimationFactory_3(vectorInfo, basicColor, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, ::AnimationFrameToImageUtil.getInstance_0().getInstanceTranslate_3(vectorInfo.getWidth_0(), vectorInfo.getHeight_0(), ::VectorAnimation.createVectorAnimation_3(vectorInfo.getPoints_0(), basicColor, animationBehaviorFactory.getOrCreateInstance_0())), ::PrimitiveIntUtil.getArrayInstance_0(), 0, 0, 0, 0, animationBehaviorFactory);
        this.initFields_VectorToImageArrayRotationAnimationFactory();
        this.init_0();
        return this;
    }
    

    function init_0() {
        local angleFactory = ::AngleFactory.getInstance_0();
        this.angleIncrement = ::jint(::jint(angleFactory.TOTAL_ANGLE) / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0());
        this.imageArray = ::ImageToRotationImageArrayUtil.getInstance_0().generate_3(this.getImage_0(), this.getAngleIncrement_0(), ::jint(angleFactory.TOTAL_ANGLE));
    }
    

    function getInstance_1(instanceId) {
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            return ::AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(this.imageArray, ::AngleInfo.getInstance_1(::jshort(this.getAngleIncrement_0())), ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::AdjustedImageArrayRotationAnimation.createAnimation_4(this.imageArray, ::AngleInfo.getInstance_1(::jshort(this.angleIncrement)), ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE), this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function getAngleIncrement_0() {
        return this.angleIncrement;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


