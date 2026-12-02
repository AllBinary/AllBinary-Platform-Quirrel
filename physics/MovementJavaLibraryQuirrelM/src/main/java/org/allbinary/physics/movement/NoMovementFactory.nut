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
// package org.allbinary.physics.movement

::NoMovementFactory <- class(::JObject) {
    static jclassname = "NoMovementFactory";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";
    movement = null;

    function initFields_NoMovementFactory() {
        this.movement = ::Movement().jinit_Movement_0();
    }

    function jinit_NoMovementFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoMovementFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("NoMovementFactory.instance" in ::jstatic)) {
            ::jstatic["NoMovementFactory.instance"] <- null;
            ::jstatic["NoMovementFactory.instance"] <- ::NoMovementFactory().jinit_NoMovementFactory_0();
        }
        return ::jstatic["NoMovementFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NoMovementFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NoMovementFactory.staticGet_instance();
    }
    

    function getMovmentInstance_0() {
        return this.movement;
    }
}


