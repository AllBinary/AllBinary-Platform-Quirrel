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

::BaseAnimationInterfaceFactoryInterfaceComposite <- class(::JObject) {
    static jclassname = "BaseAnimationInterfaceFactoryInterfaceComposite";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    basicAnimationInterfaceFactoryInterfaceArray = null;

    function initFields_BaseAnimationInterfaceFactoryInterfaceComposite() {
        ;
    }
    

    function jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(basicAnimationInterfaceFactoryInterfaceArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseAnimationInterfaceFactoryInterfaceComposite();
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
    }
    

    function getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return this.basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    function setBasicAnimationInterfaceFactoryInterfaceArray_1(basicAnimationInterfaceFactoryInterfaceArray) {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


