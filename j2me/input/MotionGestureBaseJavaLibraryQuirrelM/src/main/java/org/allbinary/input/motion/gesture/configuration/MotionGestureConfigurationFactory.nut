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

    function initFields_MotionGestureConfigurationFactory() {
    }
    function staticGet_config() {
        if (!("MotionGestureConfigurationFactory.config" in ::jstatic)) {
            ::jstatic["MotionGestureConfigurationFactory.config"] <- null;
            ::jstatic["MotionGestureConfigurationFactory.config"] <- ::MotionGestureConfiguration().jinit_MotionGestureConfiguration_0();
        }
        return ::jstatic["MotionGestureConfigurationFactory.config"];
    }
    function staticSet_config(value) {
        ::jstatic["MotionGestureConfigurationFactory.config"] <- value;
        return value;
    };
    

    function jinit_MotionGestureConfigurationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionGestureConfigurationFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::MotionGestureConfigurationFactory.staticGet_config();
    }
}


