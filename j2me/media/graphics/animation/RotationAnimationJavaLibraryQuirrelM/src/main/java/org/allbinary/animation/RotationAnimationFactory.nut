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

::RotationAnimationFactory <- class(::JObject) {
    static jclassname = "RotationAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";
    totalAngle = 0;
    angleIncrement = 0;

    function initFields_RotationAnimationFactory() {
        ;
        ;
    }
    

    function createFactory_0() {
        local totalAngle = ::AngleFactory.getInstance_0().TOTAL_ANGLE;
        return ::RotationAnimationFactory().jinit_RotationAnimationFactory_2(totalAngle, ::jshort((::jint(::jint(totalAngle) / ::GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))));
    }
    

    function jinit_RotationAnimationFactory_2(totalAngle, angleIncrement) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RotationAnimationFactory();
        this.totalAngle = totalAngle;
        this.angleIncrement = angleIncrement;
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::NullRotationAnimation.createTotalAngle_3(::AngleInfo.getInstance_1(this.angleIncrement), this.totalAngle, ::AnimationBehavior.getInstance_0());
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return ::NullRotationAnimation.createTotalAngle_3(::AngleInfo.getInstance_1(this.angleIncrement), this.totalAngle, ::AnimationBehavior.getInstance_0());
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


