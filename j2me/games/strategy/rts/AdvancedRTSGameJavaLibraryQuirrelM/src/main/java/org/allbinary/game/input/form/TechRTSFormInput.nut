/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form

::TechRTSFormInput <- class(::RTSFormInput) {
    static jclassname = "TechRTSFormInput";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    EVENT = null;
    noMoneyGameNotificationEvent = null;

    function initFields_TechRTSFormInput() {
        this.EVENT = ::AllBinaryEventObject().jinit_AllBinaryEventObject_1(this);
        ;
    }
    

    function jinit_TechRTSFormInput_1(groupInterface) {
        ::RTSFormInput.jinit_RTSFormInput_1.call(this, groupInterface);
        this.initFields_TechRTSFormInput();
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.noMoneyGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NO_MONEY, ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::RTSFormInput.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
    }
    

    function processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        ::RTSFormInput.process_1.call(this, layerManager);
        local commonStrings = ::CommonStrings.getInstance_0();
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local technologyRTSInterfaceImageItem = item;
        local rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface_0();
        this.logUtil.putF_3(::jcall(stringMaker.append_1("isUpgradeable: ").appendboolean_1(rtsInterface.isUpgradeable_0()), "toString_0"), this, commonStrings.PROCESS);
        if (rtsInterface.isUpgradeable_0()) {
            local cost = rtsInterface.getUpgradeCost_0();
            local capital = rtsPlayerLayerInterface.getCapital_0();
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            this.logUtil.putF_3(::jcall(stringMaker.appendint_1(cost).append_1("<=").appendint_1(capital.getTotalMoney_0()), "toString_0"), this, commonStrings.PROCESS);
            if ((cost <= capital.getTotalMoney_0())) {
                rtsPlayerLayerInterface.add_1(::BuildingSound.getInstance_0());
                capital.removeMoney_1(cost);
                rtsInterface.upgrade_0();
                technologyRTSInterfaceImageItem.update_0();
                ::TechEventHandler.getInstance_0().fireEvent_1(this.EVENT);
            } else {
                rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                    ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.noMoneyGameNotificationEvent);
                }
            }
        }
    }
}


