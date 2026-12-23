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

::SpriteIndexedAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "SpriteIndexedAnimationFactory";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ProceduralAnimationInterfaceFactoryInterface ";
    animationFactorySpriteScaleUtil = null;
    basicColorArray = null;

    function initFields_SpriteIndexedAnimationFactory() {
        this.animationFactorySpriteScaleUtil = ::AnimationFactorySpriteScaleUtil.getInstance_0();
        this.basicColorArray = ::BasicColorUtil.getInstance_0().ZERO_ARRAY;
    }
    

    function createCWHDXY_7(image, basicColorArray, width, height, dx, dy, animationBehaviorFactory) {
        return ::SpriteIndexedAnimationFactory().jinit_SpriteIndexedAnimationFactory_8(image, basicColorArray, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, dx, dy, animationBehaviorFactory);
    }
    

    function createCWH_5(image, basicColorArray, width, height, animationBehaviorFactory) {
        local spriteIndexedAnimationFactory = ::SpriteIndexedAnimationFactory().jinit_SpriteIndexedAnimationFactory_8(image, basicColorArray, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
        spriteIndexedAnimationFactory.initHWH_0();
        return spriteIndexedAnimationFactory;
    }
    

    function createWH_4(image, width, height, animationBehaviorFactory) {
        return ::SpriteIndexedAnimationFactory().jinit_SpriteIndexedAnimationFactory_8(image, ::BasicColorUtil.getInstance_0().ZERO_ARRAY, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
    }
    

    function jinit_SpriteIndexedAnimationFactory_8(image, basicColorArray, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory);
        this.initFields_SpriteIndexedAnimationFactory();
        this.basicColorArray = basicColorArray;
        return this;
    }
    

    function initHWH_0() {
        this.animationFactoryInitializationVisitor.dx = ::jint(-((this.animationFactoryInitializationVisitor.width >> (2 & 31))));
        this.animationFactoryInitializationVisitor.dy = ::jint(-((this.animationFactoryInitializationVisitor.height >> (2 & 31))));
        if (::AndroidUtil.isAndroid_0()) {
            this.animationFactoryInitializationVisitor.dx += (this.animationFactoryInitializationVisitor.dx <= 2147483644 ? 3 : 3 - 4294967296);
        }
    }
    

    function getInstance_1(instanceId) {
        local sprite = this.animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            return ::AdjustedSpriteIndexedAnimation().jinit_AdjustedSpriteIndexedAnimation_6(sprite, this.getImage_0(), this.basicColorArray, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(sprite, this.getImage_0(), this.basicColorArray, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return this.getInstance_1(0);
    }
}


