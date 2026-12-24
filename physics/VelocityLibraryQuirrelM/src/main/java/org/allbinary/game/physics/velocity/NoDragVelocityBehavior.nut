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
// package org.allbinary.game.physics.velocity

::NoDragVelocityBehavior <- class(::VelocityBehaviorBase) {
    static jclassname = "NoDragVelocityBehavior";
    static jpackage = "org.allbinary.game.physics.velocity";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoDragVelocityBehavior"];

    function initFields_NoDragVelocityBehavior() {
    }

    function jinit_NoDragVelocityBehavior_0() {
        if (::NoDragVelocityBehavior.jclinitstate[0] != 3) ::jclinit(::NoDragVelocityBehavior);
        ::VelocityBehaviorBase.jinit_VelocityBehaviorBase_0.call(this);
        this.initFields_NoDragVelocityBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::NoDragVelocityBehavior.jclinitstate[0] != 3) {
            ::jclinit(::NoDragVelocityBehavior);
            if (!("NoDragVelocityBehavior.instance" in ::jstatic)) {
                ::jstatic["NoDragVelocityBehavior.instance"] <- null;
                ::jstatic["NoDragVelocityBehavior.instance"] <- ::NoDragVelocityBehavior().jinit_NoDragVelocityBehavior_0();
            }
        }
        return ::jstatic["NoDragVelocityBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::NoDragVelocityBehavior.jclinitstate[0] != 3) ::jclinit(::NoDragVelocityBehavior);
        ::jstatic["NoDragVelocityBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoDragVelocityBehavior, ["instance"]);
    }
}


