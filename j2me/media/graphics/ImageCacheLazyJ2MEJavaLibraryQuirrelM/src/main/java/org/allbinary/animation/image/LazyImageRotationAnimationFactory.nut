/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::LazyImageRotationAnimationFactory <- class(::JObject) {
    static jclassname = "LazyImageRotationAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    layoutIndex = 0;
    animationInterfaceFactoryInterface = null;
    scaleProperties = null;

    function initFields_LazyImageRotationAnimationFactory() {
        ;
        ;
        this.scaleProperties = ::ScaleProperties.staticGet_instance();
    }
    

    function jinit_LazyImageRotationAnimationFactory_3(layoutIndex, associatedLazyAnimationId, animationInterfaceFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LazyImageRotationAnimationFactory();
        this.layoutIndex = layoutIndex;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        ::ImageCacheFactory.getInstance_0().hasAnyLazyAnimationFactories = true;
        if ((this.animationInterfaceFactoryInterface.animationBehaviorFactory == ::AnimationBehaviorFactory.getInstance_0())) {
            ::ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        return this;
    }
    

    function getInstance_1(instanceId) {
        if (this.animationInterfaceFactoryInterface.getImage_0().isReady_0()) {
            this.animationInterfaceFactoryInterface.setInitialScale_1(this.scaleProperties);
            return this.animationInterfaceFactoryInterface.getInstance_1(instanceId);
        } else {
            return ::LazyImageRotationAnimation().jinit_LazyImageRotationAnimation_5(this.layoutIndex, instanceId, this.scaleProperties, this.animationInterfaceFactoryInterface, this.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    

    function setInitialScale_1(scaleProperties) {
        this.scaleProperties = scaleProperties;
    }
}


