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

::VectorRotationAnimationInterfaceFactory <- class(::JObject) {
    static jclassname = "VectorRotationAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    currentPoints = null;
    basicColor = null;
    animationBehaviorFactory = null;

    function initFields_VectorRotationAnimationInterfaceFactory() {
        this.currentPoints = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY;
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        ;
    }
    

    function jinit_VectorRotationAnimationInterfaceFactory_3(currentPoints, basicColor, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorRotationAnimationInterfaceFactory();
        this.currentPoints = currentPoints;
        this.setBasicColorP_1(basicColor);
        this.animationBehaviorFactory = animationBehaviorFactory;
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::VectorRotationAnimation().jinit_VectorRotationAnimation_3(this.currentPoints, this.getBasicColorP_0(), this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


