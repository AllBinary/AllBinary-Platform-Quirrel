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

::VectorExplosionAnimationFactory <- class(::JObject) {
    static jclassname = "VectorExplosionAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ProceduralAnimationInterfaceFactoryInterface ";
    vectorExplosionGenerator = null;
    basicColor = null;
    animationBehaviorFactory = null;

    function initFields_VectorExplosionAnimationFactory() {
        this.vectorExplosionGenerator = ::VectorExplosionGenerator.getInstance_0();
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        ;
    }
    

    function jinit_VectorExplosionAnimationFactory_2(basicColor, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorExplosionAnimationFactory();
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function getInstanceAnimation_1(animationInterface) {
        local vectorRotationAnimationInterface = animationInterface;
        local frame = vectorRotationAnimationInterface.getFrame_0();
        local framePoints = vectorRotationAnimationInterface.getPoints_1(frame);
        local points = this.vectorExplosionGenerator.getInstance_3(framePoints, 6, this.vectorExplosionGenerator.ROTATION);
        return ::VectorRotationAnimation().jinit_VectorRotationAnimation_3(points, this.getBasicColorP_0(), this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
}


