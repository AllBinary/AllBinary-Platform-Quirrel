/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.form

::UnitRTSFormInput <- class(::RTSFormInput) {
    static jclassname = "UnitRTSFormInput";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "UnitRTSFormInput"];
    noMoneyGameNotificationEvent = null;
    newUnitGameNotificationEvent = null;

    function initFields_UnitRTSFormInput() {
        ;
        ;
    }
    function staticGet_DECAL_ID() {
        if (::UnitRTSFormInput.jclinitstate[0] != 3) {
            ::jclinit(::UnitRTSFormInput);
            if (!("UnitRTSFormInput.DECAL_ID" in ::jstatic)) {
                ::jstatic["UnitRTSFormInput.DECAL_ID"] <- null;
                ::jstatic["UnitRTSFormInput.DECAL_ID"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(23);
            }
        }
        return ::jstatic["UnitRTSFormInput.DECAL_ID"];
    }
    function staticSet_DECAL_ID(value) {
        if (::UnitRTSFormInput.jclinitstate[0] != 3) ::jclinit(::UnitRTSFormInput);
        ::jstatic["UnitRTSFormInput.DECAL_ID"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UnitRTSFormInput, ["DECAL_ID"]);
    }
    

    function jinit_UnitRTSFormInput_1(groupInterface) {
        if (::UnitRTSFormInput.jclinitstate[0] != 3) ::jclinit(::UnitRTSFormInput);
        ::RTSFormInput.jinit_RTSFormInput_1.call(this, groupInterface);
        this.initFields_UnitRTSFormInput();
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.noMoneyGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        this.newUnitGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NEW_UNIT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        this.getHashtable_0().put_2(::WorkWaypoint.staticGet_ID(), smallIntegerSingletonFactory.getAt_1(50));
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::RTSFormInput.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.newUnitGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
    }
    

    function processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        ::RTSFormInput.process_1.call(this, layerManager);
        local associatedRtsLayer2 = associatedRtsLayer;
        local geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase;
        local geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition_0();
        this.getHashtable_0().put_2(::Layer.staticGet_ID(), associatedRtsLayer);
        this.getHashtable_0().put_2(::UnitRTSFormInput.staticGet_DECAL_ID(), (rtsPlayerLayerInterface).getDecalBasicColor_0());
        if ((this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance_3(layerManager, item, geographicMapCellPosition);
        } else {
            local selectedCellPoint = geographicMapCellPosition.getPoint_0();
            local positionedLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex];
            positionedLayer.setPosition_3(selectedCellPoint.getX_0(), selectedCellPoint.getY_0(), positionedLayer.getZP_0());
            local geographicMapCompositeInterface = positionedLayer.allBinaryGameLayerManagerP;
            local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            positionedLayer.geographicMapCellPositionAreaBase.update_1(geographicMapInterface);
        }
        local cellPoint = geographicMapCellPosition.getMidPoint_0();
        local rtsLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex];
        rtsLayer.setPosition_3(::jint(cellPoint.getX_0() - rtsLayer.getHalfWidth_0()), ::jint(cellPoint.getY_0() - rtsLayer.getHalfHeight_0()), rtsLayer.getZP_0());
        this.attemptBuild_5(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex);
    }
    

    function attemptBuild_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        local cost = layerInterface.getCost_0();
        local capital = rtsPlayerLayerInterface.getCapital_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Trying to Build: ");
        stringBuffer.append_1(::jcall(layerInterface, "getName_0"));
        stringBuffer.append_1(" for: $");
        stringBuffer.appendint_1(cost);
        stringBuffer.append_1(" with ");
        stringBuffer.appendint_1(capital.getTotalMoney_0());
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "attemptBuild");
        if ((cost <= capital.getTotalMoney_0())) {
            layerInterface.construct_1(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
            rtsPlayerLayerInterface.add_1(::BuildingSound.getInstance_0());
            capital.removeMoney_1(cost);
            ::AssignWaypointsUtil.getInstance_0().set_2(layerInterface, associatedRtsLayer);
            layerManager.appendAt_2(layerInterface, ::PlayersSingletonFactory.staticGet_total());
            local advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface;
            local advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0();
            advancedPlayerOwnedRTSLayers.addUnit_1(layerInterface);
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.newUnitGameNotificationEvent);
            }
        } else {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.noMoneyGameNotificationEvent);
            }
        }
    }
}


