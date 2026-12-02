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

::VehicleFrictionProperties <- class(::FrictionProperties) {
    static jclassname = "VehicleFrictionProperties";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    TIRE_FRICTION_NOMINATOR = 0;
    BRAKE_FRICTION_NOMINATOR = 0;
    AIR_FRICTION_NOMINATOR = 0;
    CRASH_FRICTION_NOMINATOR = 0;

    function initFields_VehicleFrictionProperties() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_VehicleFrictionProperties_4(tireFriction, brakeFriction, airFriction, crashFriction) {
        ::FrictionProperties.jinit_FrictionProperties_0.call(this);
        this.initFields_VehicleFrictionProperties();
        this.TIRE_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - tireFriction);
        this.BRAKE_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - brakeFriction);
        this.AIR_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - airFriction);
        this.CRASH_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - crashFriction);
        return this;
    }
    

    function getTireFrictionNominator_0() {
        return this.TIRE_FRICTION_NOMINATOR;
    }
    

    function getBrakeFrictionNominator_0() {
        return this.BRAKE_FRICTION_NOMINATOR;
    }
    

    function getAirFrictionNominator_0() {
        return this.AIR_FRICTION_NOMINATOR;
    }
    

    function getCrashFrictionNominator_0() {
        return this.CRASH_FRICTION_NOMINATOR;
    }
}


