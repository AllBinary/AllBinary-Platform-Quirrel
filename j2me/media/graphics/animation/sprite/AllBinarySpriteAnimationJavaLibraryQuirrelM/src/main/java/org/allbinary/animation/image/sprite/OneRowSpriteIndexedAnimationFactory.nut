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

::OneRowSpriteIndexedAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "OneRowSpriteIndexedAnimationFactory";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ";
    animationFactorySpriteScaleUtil = null;

    function initFields_OneRowSpriteIndexedAnimationFactory() {
        this.animationFactorySpriteScaleUtil = ::AnimationFactorySpriteScaleUtil.getInstance_0();
    }
    

    function createFactoryDX_3(image, dx, animationBehaviorFactory) {
        local oneRowSpriteIndexedAnimationFactory = ::OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
        oneRowSpriteIndexedAnimationFactory.initW_1(dx);
        return oneRowSpriteIndexedAnimationFactory;
    }
    

    function createFactoryDXY_4(image, dx, dy, animationBehaviorFactory) {
        local oneRowSpriteIndexedAnimationFactory = ::OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
        oneRowSpriteIndexedAnimationFactory.init_2(dx, dy);
        return oneRowSpriteIndexedAnimationFactory;
    }
    

    function createFactoryWH_4(image, width, height, animationBehaviorFactory) {
        return ::OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
    }
    

    function createFactory_2(image, animationBehaviorFactory) {
        return ::OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(image, ::PrimitiveIntUtil.getArrayInstance_0(), image.getHeight_0(), image.getHeight_0(), 0, 0, animationBehaviorFactory);
    }
    

    function jinit_OneRowSpriteIndexedAnimationFactory_7(image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory);
        this.initFields_OneRowSpriteIndexedAnimationFactory();
        return this;
    }
    

    function init_2(dx, dy) {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
    }
    

    function initW_1(dx) {
        this.init_2(dx, 0);
        this.animationFactoryInitializationVisitor.dx = ::jint(this.animationFactoryInitializationVisitor.dx + ::jint(-((this.animationFactoryInitializationVisitor.width >> (2 & 31)))));
    }
    

    function getInstance_1(instanceId) {
        local sprite = this.animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))) {
            return ::AdjustedSpriteIndexedAnimation().jinit_AdjustedSpriteIndexedAnimation_6(sprite, this.getImage_0(), ::BasicColorUtil.getInstance_0().ZERO_ARRAY, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(sprite, this.getImage_0(), ::BasicColorUtil.getInstance_0().ZERO_ARRAY, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


