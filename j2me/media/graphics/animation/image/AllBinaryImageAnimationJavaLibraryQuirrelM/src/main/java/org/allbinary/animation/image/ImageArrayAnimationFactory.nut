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

::ImageArrayAnimationFactory <- class(::JObject) {
    static jclassname = "ImageArrayAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    dx = 0;
    dy = 0;
    imageArray = null;
    animationBehaviorFactory = null;

    function initFields_ImageArrayAnimationFactory() {
        this.dx = 0;
        this.dy = 0;
        ;
        ;
    }
    

    function jinit_ImageArrayAnimationFactory_4(imageArray, dx, dy, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageArrayAnimationFactory();
        this.imageArray = imageArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.dx = dx;
        this.dy = dy;
        return this;
    }
    

    function getInstance_1(instanceId) {
        if (((this.dx != 0) || (this.dy != 0))) {
            return ::AdjustedImageArrayAnimation().jinit_AdjustedImageArrayAnimation_4(this.imageArray, this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return ::ImageArrayAnimation().jinit_ImageArrayAnimation_2(this.imageArray, ::AnimationBehavior.getInstance_0());
        }
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


