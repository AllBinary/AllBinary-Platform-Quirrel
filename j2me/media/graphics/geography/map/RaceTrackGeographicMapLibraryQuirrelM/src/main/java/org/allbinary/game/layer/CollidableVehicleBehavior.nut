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

::CollidableVehicleBehavior <- class(::CollidableDestroyableDamageableBehavior) {
    static jclassname = "CollidableVehicleBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    totalImpactVelocity = 0;
    halfImpactVelocityX = 0;
    halfImpactVelocityY = 0;

    function initFields_CollidableVehicleBehavior() {
        this.totalImpactVelocity = 0;
        this.halfImpactVelocityX = 0;
        this.halfImpactVelocityY = 0;
    }
    

    function jinit_CollidableVehicleBehavior_1(collidable) {
        ::CollidableDestroyableDamageableBehavior.jinit_CollidableDestroyableDamageableBehavior_1.call(this, collidable);
        this.initFields_CollidableVehicleBehavior();
        return this;
    }
    

    function collide_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local collisionTypeFactory = ::CollisionTypeFactory.getInstance_0();
        local collisionType = collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(ownerLayer);
        if ((collisionType == collisionTypeFactory.PICKUP)) {
            local collidableDestroyableDamageableLayer = (ownerLayer);
            collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1(collidableInterfaceCompositeInterface);
        } else if ((collisionType == collisionTypeFactory.COLLISION)) {
            ::CollidableDestroyableDamageableBehavior.collide_2.call(this, ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideVehicle_2(ownerLayer, collidableInterfaceCompositeInterface);
        }
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2("Don't Use Interface Version It Is Slower", this);
    }
    

    function collideVehicle_2(ownerLayer, vehiclePropertiesCompositeInterface) {
        local ownerVehicleLayerInterface = (ownerLayer);
        local ownerVehicleProperties = ownerVehicleLayerInterface.getVehicleProperties_0();
        local vehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties_0();
        local impactVelocityX = (ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0() - vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0());
        local impactVelocityY = (ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() - vehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0());
        if ((impactVelocityX != 0)) {
            this.halfImpactVelocityX = ((impactVelocityX >> (1 & 63)));
            ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(this.halfImpactVelocityX);
            vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(this.halfImpactVelocityX);
        } else {
        }
        if ((impactVelocityY != 0)) {
            this.halfImpactVelocityY = ((impactVelocityY >> (1 & 63)));
            ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addlong_1(this.halfImpactVelocityY);
            vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(this.halfImpactVelocityY);
        } else {
        }
        this.collideFriction_1(ownerVehicleLayerInterface);
        this.collideFriction_1(vehiclePropertiesCompositeInterface);
        this.totalImpactVelocity = (impactVelocityX + impactVelocityY);
    }
    

    function collideFriction_1(vehiclePropertiesCompositeInterface) {
        local vehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0();
        vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2(vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVelocityProperties_0(), vehicleFrictionProperties.getCrashFrictionNominator_0());
    }
}


