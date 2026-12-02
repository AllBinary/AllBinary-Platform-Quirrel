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

::HealthBarFactory <- class(::JObject) {
    static jclassname = "HealthBarFactory";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " ";

    function initFields_HealthBarFactory() {
    }

    function jinit_HealthBarFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HealthBarFactory();
        return this;
    }
    

    function getInstance_4(layerInterface, healthInterface, location, direction) {
        if (::OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
            local featuredAnimationInterfaceFactoryInterfaceFactory = ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0();
            local healthBarAnimationInterfaceFactory = featuredAnimationInterfaceFactoryInterfaceFactory.get_1(::Health.staticGet_NAME());
            return ::HealthBar().jinit_HealthBar_4(layerInterface, healthInterface, healthBarAnimationInterfaceFactory.getInstanceByLocation_2(layerInterface, location), direction);
        } else {
            return ::HealthBar().jinit_HealthBar_4(layerInterface, healthInterface, ::HealthBarTwodAnimation().jinit_HealthBarTwodAnimation_2(layerInterface, location), direction);
        }
    }
}


