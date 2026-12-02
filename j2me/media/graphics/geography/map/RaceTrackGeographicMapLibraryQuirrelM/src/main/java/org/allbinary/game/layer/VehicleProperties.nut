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

::VehicleProperties <- class(::JObject) {
    static jclassname = "VehicleProperties";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    velocityProperties = null;
    vehicleFrictionProperties = null;

    function initFields_VehicleProperties() {
        ;
        ;
    }
    

    function jinit_VehicleProperties_2(velocityProperties, vehicleFrictionProperties) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VehicleProperties();
        this.velocityProperties = velocityProperties;
        this.vehicleFrictionProperties = vehicleFrictionProperties;
        return this;
    }
    

    function getVehicleFrictionProperties_0() {
        return this.vehicleFrictionProperties;
    }
    

    function setVehicleFrictionProperties_1(vehicleFrictionProperties) {
        this.vehicleFrictionProperties = vehicleFrictionProperties;
    }
    

    function getVelocityProperties_0() {
        return this.velocityProperties;
    }
}


