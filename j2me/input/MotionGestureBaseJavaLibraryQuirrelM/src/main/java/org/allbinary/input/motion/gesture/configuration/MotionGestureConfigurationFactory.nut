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
// package org.allbinary.input.motion.gesture.configuration

::MotionGestureConfigurationFactory <- class(::JObject) {
    static jclassname = "MotionGestureConfigurationFactory";
    static jpackage = "org.allbinary.input.motion.gesture.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "MotionGestureConfigurationFactory"];

    function initFields_MotionGestureConfigurationFactory() {
    }
    function staticGet_config() {
        if (::MotionGestureConfigurationFactory.jclinitstate[0] != 3) {
            ::jclinit(::MotionGestureConfigurationFactory);
            if (!("MotionGestureConfigurationFactory.config" in ::jstatic)) {
                ::jstatic["MotionGestureConfigurationFactory.config"] <- null;
                ::jstatic["MotionGestureConfigurationFactory.config"] <- ::MotionGestureConfiguration().jinit_MotionGestureConfiguration_0();
            }
        }
        return ::jstatic["MotionGestureConfigurationFactory.config"];
    }
    function staticSet_config(value) {
        if (::MotionGestureConfigurationFactory.jclinitstate[0] != 3) ::jclinit(::MotionGestureConfigurationFactory);
        ::jstatic["MotionGestureConfigurationFactory.config"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MotionGestureConfigurationFactory, ["config"]);
    }
    

    function jinit_MotionGestureConfigurationFactory_0() {
        if (::MotionGestureConfigurationFactory.jclinitstate[0] != 3) ::jclinit(::MotionGestureConfigurationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionGestureConfigurationFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::MotionGestureConfigurationFactory.staticGet_config();
    }
}


