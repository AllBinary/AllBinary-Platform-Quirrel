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

::VectorAnimationInterfaceFactory <- class(::JObject) {
    static jclassname = "VectorAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    currentPoints = null;
    basicColor = null;
    animationBehaviorFactory = null;

    function initFields_VectorAnimationInterfaceFactory() {
        ;
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        ;
    }
    

    function jinit_VectorAnimationInterfaceFactory_3(currentPoints, basicColor, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorAnimationInterfaceFactory();
        this.currentPoints = currentPoints;
        this.setBasicColorP_1(basicColor);
        this.animationBehaviorFactory = animationBehaviorFactory;
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::VectorAnimation().jinit_VectorAnimation_3(this.currentPoints, this.getBasicColorP_0(), this.animationBehaviorFactory.getOrCreateInstance_0());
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


