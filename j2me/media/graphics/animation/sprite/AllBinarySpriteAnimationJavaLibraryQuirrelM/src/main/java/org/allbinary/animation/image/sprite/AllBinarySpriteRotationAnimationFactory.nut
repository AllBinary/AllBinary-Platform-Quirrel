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
// package org.allbinary.animation.image.sprite

::AllBinarySpriteRotationAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "AllBinarySpriteRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ProceduralAnimationInterfaceFactoryInterface ";
    animationFactorySpriteScaleUtil = null;

    function initFields_AllBinarySpriteRotationAnimationFactory() {
        this.animationFactorySpriteScaleUtil = ::AnimationFactorySpriteScaleUtil.getInstance_0();
    }
    

    function createWHDY_4(image, dx, dy, animationBehaviorFactory) {
        local spriteRotationAnimationFactory = ::AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), ((image.getHeight_0() >> (2 & 31))), ((image.getHeight_0() >> (2 & 31))), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.initWH_2(dx, dy);
        return spriteRotationAnimationFactory;
    }
    

    function createWH_2(image, animationBehaviorFactory) {
        return ::AllBinarySpriteRotationAnimationFactory.createWHDY_4(image, 0, 0, animationBehaviorFactory);
    }
    

    function createDXY_4(image, dx, dy, animationBehaviorFactory) {
        local spriteRotationAnimationFactory = ::AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.init_2(dx, dy);
        return spriteRotationAnimationFactory;
    }
    

    function createDXYQ_4(image, dx, dy, animationBehaviorFactory) {
        local spriteRotationAnimationFactory = ::AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), ((image.getHeight_0() >> (2 & 31))), ((image.getHeight_0() >> (2 & 31))), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.init_2(dx, dy);
        return spriteRotationAnimationFactory;
    }
    

    function createQ_2(image, animationBehaviorFactory) {
        return ::AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), ((image.getHeight_0() >> (2 & 31))), ((image.getHeight_0() >> (2 & 31))), 0, 0, animationBehaviorFactory);
    }
    

    function createWHF_2(image, animationBehaviorFactory) {
        return ::AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
    }
    

    function jinit_AllBinarySpriteRotationAnimationFactory_7(image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory);
        this.initFields_AllBinarySpriteRotationAnimationFactory();
        if ((animationBehaviorFactory == ::AnimationBehaviorFactory.getInstance_0())) {
            ::ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        return this;
    }
    

    function init_2(dx, dy) {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
    }
    

    function initWH_2(dx, dy) {
        this.init_2(dx, dy);
        this.animationFactoryInitializationVisitor.dx = ::jint(this.animationFactoryInitializationVisitor.dx + ::jint(::jint(-this.animationFactoryInitializationVisitor.width) / 5));
        this.animationFactoryInitializationVisitor.dy = ::jint(this.animationFactoryInitializationVisitor.dy + ::jint(::jint(-this.animationFactoryInitializationVisitor.height) / 5));
    }
    

    function getInstance_1(instanceId) {
        local sprite = this.animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            return ::AllBinaryAdjustedSpriteRotationAnimation().jinit_AllBinaryAdjustedSpriteRotationAnimation_5(sprite, this.getImage_0(), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::AllBinarySpriteRotationAnimation().jinit_AllBinarySpriteRotationAnimation_3(sprite, this.getImage_0(), this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return this.getInstance_1(0);
    }
}


