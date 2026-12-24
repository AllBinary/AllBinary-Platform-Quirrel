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
// package org.allbinary.game.physics.velocity

::DragVelocityBehavior <- class(::VelocityBehaviorBase) {
    static jclassname = "DragVelocityBehavior";
    static jpackage = "org.allbinary.game.physics.velocity";
    static jinterfaces = " ";
    static jclinitstate = [0, "DragVelocityBehavior"];

    function initFields_DragVelocityBehavior() {
    }

    function jinit_DragVelocityBehavior_0() {
        if (::DragVelocityBehavior.jclinitstate[0] != 3) ::jclinit(::DragVelocityBehavior);
        ::VelocityBehaviorBase.jinit_VelocityBehaviorBase_0.call(this);
        this.initFields_DragVelocityBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::DragVelocityBehavior.jclinitstate[0] != 3) {
            ::jclinit(::DragVelocityBehavior);
            if (!("DragVelocityBehavior.instance" in ::jstatic)) {
                ::jstatic["DragVelocityBehavior.instance"] <- null;
                ::jstatic["DragVelocityBehavior.instance"] <- ::DragVelocityBehavior().jinit_DragVelocityBehavior_0();
            }
        }
        return ::jstatic["DragVelocityBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::DragVelocityBehavior.jclinitstate[0] != 3) ::jclinit(::DragVelocityBehavior);
        ::jstatic["DragVelocityBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DragVelocityBehavior, ["instance"]);
    }
    

    function reduce_3(velocityProperties, nominator, denominator) {
        if ((velocityProperties.getVelocityXBasicDecimalP_0().getUnscaled_0() != 0)) {
            local basicDecimal = velocityProperties.getVelocityXBasicDecimalP_0();
            basicDecimal.multiplyint_1(nominator);
            basicDecimal.divideint_1(denominator);
        }
        if ((velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() != 0)) {
            local basicDecimal = velocityProperties.getVelocityYBasicDecimalP_0();
            basicDecimal.multiplyint_1(nominator);
            basicDecimal.divideint_1(denominator);
        }
    }
    

    function reduceX_3(velocityProperties, nominator, denominator) {
        local basicDecimal = velocityProperties.getVelocityXBasicDecimalP_0();
        if ((basicDecimal.getUnscaled_0() != 0)) {
            basicDecimal.multiplyint_1(nominator);
            basicDecimal.divideint_1(denominator);
        }
    }
    

    function reduceY_3(velocityProperties, nominator, denominator) {
        if ((velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() != 0)) {
            local basicDecimal = velocityProperties.getVelocityYBasicDecimalP_0();
            basicDecimal.multiplyint_1(nominator);
            basicDecimal.divideint_1(denominator);
        }
    }
}


