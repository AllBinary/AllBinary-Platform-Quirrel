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

::IndependentVectorExplosionRotationAnimationFactory <- class(::JObject) {
    static jclassname = "IndependentVectorExplosionRotationAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ProceduralAnimationInterfaceFactoryInterface ";
    framePoints = null;
    vectorInfo = null;
    basicColor = null;
    vectorAnimationFactoryInterface = null;
    vectorExplosionGenerator = null;

    function initFields_IndependentVectorExplosionRotationAnimationFactory() {
        this.framePoints = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY;
        ;
        ;
        ;
        this.vectorExplosionGenerator = ::VectorExplosionGenerator.getInstance_0();
    }
    

    function jinit_IndependentVectorExplosionRotationAnimationFactory_3(vectorInfo, basicColor, vectorAnimationFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IndependentVectorExplosionRotationAnimationFactory();
        this.vectorInfo = vectorInfo;
        this.basicColor = basicColor;
        this.vectorAnimationFactoryInterface = vectorAnimationFactoryInterface;
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.framePoints = ::VectorRotationGenerator.getInstance_0().getInstance_1(this.vectorInfo);
    }
    

    function getInstanceAnimation_1(animationInterface) {
        local frame = 0;
        if ((animationInterface != null)) {
            local rotationAnimationInterface = animationInterface;
            frame = rotationAnimationInterface.getFrame_0();
        }
        local points = this.vectorExplosionGenerator.getInstance_3(this.framePoints[frame], 6, this.vectorExplosionGenerator.ROTATION);
        return this.vectorAnimationFactoryInterface.getInstance_2(points, this.basicColor);
    }
}


