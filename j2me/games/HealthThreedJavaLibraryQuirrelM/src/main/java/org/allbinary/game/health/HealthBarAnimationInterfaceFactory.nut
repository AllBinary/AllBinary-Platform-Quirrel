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
// package org.allbinary.game.health

::HealthBarAnimationInterfaceFactory <- class(::JObject) {
    static jclassname = "HealthBarAnimationInterfaceFactory";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";

    function initFields_HealthBarAnimationInterfaceFactory() {
    }
    

    function jinit_HealthBarAnimationInterfaceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HealthBarAnimationInterfaceFactory();
        return this;
    }
    

    function getInstanceByLocation_2(layerInterface, location) {
        return ::HealthBarThreedAnimation().jinit_HealthBarThreedAnimation_2(layerInterface, location);
    }
    

    function getInstance_1(instanceId) {
        return null;
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return null;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


