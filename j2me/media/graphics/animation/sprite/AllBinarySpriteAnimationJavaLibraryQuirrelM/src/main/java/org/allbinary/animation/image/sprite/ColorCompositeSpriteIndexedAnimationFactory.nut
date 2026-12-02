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

::ColorCompositeSpriteIndexedAnimationFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "ColorCompositeSpriteIndexedAnimationFactory";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ProceduralAnimationInterfaceFactoryInterface ";
    animationFactorySpriteScaleUtil = null;
    basicColorArray = null;

    function initFields_ColorCompositeSpriteIndexedAnimationFactory() {
        this.animationFactorySpriteScaleUtil = ::AnimationFactorySpriteScaleUtil.getInstance_0();
        ;
    }
    

    function jinit_ColorCompositeSpriteIndexedAnimationFactory_5(image, basicColorArray, width, height, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory);
        this.initFields_ColorCompositeSpriteIndexedAnimationFactory();
        this.basicColorArray = basicColorArray;
        return this;
    }
    

    function getInstance_1(instanceId) {
        local sprite = this.animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        return ::SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(sprite, this.getImage_0(), this.basicColorArray, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return this.getInstance_1(0);
    }
}


