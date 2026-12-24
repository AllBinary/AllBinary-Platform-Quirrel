/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullVehicleLayer <- class(::JObject) {
    static jclassname = "NullVehicleLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " VehicleLayerInterface ";
    static jclinitstate = [0, "NullVehicleLayer"];

    function initFields_NullVehicleLayer() {
    }

    function jinit_NullVehicleLayer_0() {
        if (::NullVehicleLayer.jclinitstate[0] != 3) ::jclinit(::NullVehicleLayer);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullVehicleLayer();
        return this;
    }
    function staticGet_NULL_VEHICLE_LAYER() {
        if (::NullVehicleLayer.jclinitstate[0] != 3) {
            ::jclinit(::NullVehicleLayer);
            if (!("NullVehicleLayer.NULL_VEHICLE_LAYER" in ::jstatic)) {
                ::jstatic["NullVehicleLayer.NULL_VEHICLE_LAYER"] <- null;
                ::jstatic["NullVehicleLayer.NULL_VEHICLE_LAYER"] <- ::NullVehicleLayer().jinit_NullVehicleLayer_0();
            }
        }
        return ::jstatic["NullVehicleLayer.NULL_VEHICLE_LAYER"];
    }
    function staticSet_NULL_VEHICLE_LAYER(value) {
        if (::NullVehicleLayer.jclinitstate[0] != 3) ::jclinit(::NullVehicleLayer);
        ::jstatic["NullVehicleLayer.NULL_VEHICLE_LAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullVehicleLayer, ["NULL_VEHICLE_LAYER"]);
    }
    

    function getName_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGroupInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setPosition_3(x, y, z) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHeight_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWidth_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHalfHeight_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHalfWidth_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getXP_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getYP_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getZP_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getX2_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getY2_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getZ2_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isVisible_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function moveDXYZ_3(dx, dy, dz) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setVisible_1(visible) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function implmentsTickableInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function implmentsCollidableInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function implmentsGameInputInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function implmentsArtificialIntelligenceCompositeInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getType_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getVehicleProperties_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGameKeyEventList_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getSpeedBasicDecimal_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isReadyForExplosion_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRotationAnimationInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setRotationAnimationInterface_1(animationInterface) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isDestroyed_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isFinish_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getFinalPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function handleFinish_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGeographicMapCellPositionTracking_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGeographicMapCellHistoryArray_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setGeographicMapCellHistoryArray_1(geographicMapCellHistory) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function paint_1(graphics) {
    }
    

    function paintThreed_1(graphics) {
    }
}


