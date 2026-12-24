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
    static jclinitstate = [0, "NoMovementFactory"];
    movement = null;

    function initFields_NoMovementFactory() {
        this.movement = ::Movement().jinit_Movement_0();
    }

    function jinit_NoMovementFactory_0() {
        if (::NoMovementFactory.jclinitstate[0] != 3) ::jclinit(::NoMovementFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoMovementFactory();
        return this;
    }
    function staticGet_instance() {
        if (::NoMovementFactory.jclinitstate[0] != 3) {
            ::jclinit(::NoMovementFactory);
            if (!("NoMovementFactory.instance" in ::jstatic)) {
                ::jstatic["NoMovementFactory.instance"] <- null;
                ::jstatic["NoMovementFactory.instance"] <- ::NoMovementFactory().jinit_NoMovementFactory_0();
            }
        }
        return ::jstatic["NoMovementFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::NoMovementFactory.jclinitstate[0] != 3) ::jclinit(::NoMovementFactory);
        ::jstatic["NoMovementFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoMovementFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NoMovementFactory.staticGet_instance();
    }
    

    function getMovmentInstance_0() {
        return this.movement;
    }
}


