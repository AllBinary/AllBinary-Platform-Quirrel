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
// package org.allbinary.game.layer

::Driver <- class(::JObject) {
    static jclassname = "Driver";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "Driver"];
    turnSpeed = null;
    trackPathSelectionSkill = null;
    aggression = null;

    function initFields_Driver() {
        this.turnSpeed = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
        this.trackPathSelectionSkill = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
        ;
    }
    function staticGet_NULL_DRIVER() {
        if (::Driver.jclinitstate[0] != 3) {
            ::jclinit(::Driver);
            if (!("Driver.NULL_DRIVER" in ::jstatic)) {
                ::jstatic["Driver.NULL_DRIVER"] <- null;
                ::jstatic["Driver.NULL_DRIVER"] <- ::Driver().jinit_Driver_3(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), ::Aggression().jinit_Aggression_3(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)));
            }
        }
        return ::jstatic["Driver.NULL_DRIVER"];
    }
    function staticSet_NULL_DRIVER(value) {
        if (::Driver.jclinitstate[0] != 3) ::jclinit(::Driver);
        ::jstatic["Driver.NULL_DRIVER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Driver, ["NULL_DRIVER"]);
    }
    

    function jinit_Driver_3(turnSpeed, trackPathSelectionSkill, aggression) {
        if (::Driver.jclinitstate[0] != 3) ::jclinit(::Driver);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Driver();
        this.setTurnSpeed_1(turnSpeed);
        this.setTrackPathSelectionSkill_1(trackPathSelectionSkill);
        this.aggression = aggression;
        return this;
    }
    

    function getTurnSpeed_0() {
        return this.turnSpeed;
    }
    

    function setTurnSpeed_1(turnSpeed) {
        this.turnSpeed = turnSpeed;
    }
    

    function getTrackPathSelectionSkill_0() {
        return this.trackPathSelectionSkill;
    }
    

    function setTrackPathSelectionSkill_1(trackPathSelectionSkill) {
        this.trackPathSelectionSkill = trackPathSelectionSkill;
    }
    

    function getAggression_0() {
        return this.aggression;
    }
    

    function setAggression_1(aggression) {
        this.aggression = aggression;
    }
}


