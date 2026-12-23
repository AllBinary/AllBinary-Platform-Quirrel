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
// package org.allbinary.game.input

::ScrollMapPlayerGameInput <- class(::PlayerGameInput) {
    static jclassname = "ScrollMapPlayerGameInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    inputProcessorArray = null;
    border = 0;
    inputList = null;
    isSingleKeyProcessing = false;
    geographicMapInterface = null;
    maxBottom = 0;
    maxRight = 0;
    scrollMapEvent = null;

    function initFields_ScrollMapPlayerGameInput() {
        this.inputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        this.border = 150;
        ;
        this.isSingleKeyProcessing = (::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS) || ::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_PRESS));
        ;
        ;
        ;
        this.scrollMapEvent = ::ScrollMapEvent().jinit_ScrollMapEvent_1(this);
    }
    

    function jinit_ScrollMapPlayerGameInput_3(geographicMapInterface, list, playerInputId) {
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, list, ::BasicArrayListD().jinit_BasicArrayListD_0(), playerInputId);
        this.initFields_ScrollMapPlayerGameInput();
        this.initInputProcessors_0();
        this.geographicMapInterface = geographicMapInterface;
        this.inputList = list;
        this.init_0();
        return this;
    }
    

    function move_2(dx, dy) {
        local terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        terrainTiledLayer.moveDXY_2(::jint(-dx), ::jint(-dy));
        this.scrollMapEvent.setDxDy_2(::jint(-dx), ::jint(-dy));
        ::ScrollMapEventHandler.getInstance_0().fireEvent_1(this.scrollMapEvent);
    }
    

    function init_0() {
        this.maxBottom = this.getSpecialHeight_0();
        this.maxRight = this.getSpecialWidth_0();
    }
    

    function scrollMiddleX_0() {
        local terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.move_2(::jint(-terrainTiledLayer.getXP_0()), 0);
        if ((terrainTiledLayer.getWidth_0() < displayInfo.getLastWidth_0())) {
            local diffX = (((::jint(displayInfo.getLastWidth_0() - terrainTiledLayer.getWidth_0())) >> (1 & 31)));
            this.move_2(::jint(-diffX), 0);
        } else {
            local diffX = (((::jint(terrainTiledLayer.getWidth_0() - displayInfo.getLastWidth_0())) >> (1 & 31)));
            this.move_2(diffX, 0);
        }
    }
    

    function scrollY_1(anchor) {
        local terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        if ((anchor == ::Graphics.staticGet_TOP())) {
            this.logUtil.putF_3("Top", this, "scrollY");
        } else if ((anchor == ::Graphics.staticGet_BOTTOM())) {
            this.logUtil.putF_3("Bottom", this, "scrollY");
            local diffY = (::jint(terrainTiledLayer.getHeight_0() - displayInfo.getLastHeight_0()));
            this.move_2(0, diffY);
        } else if ((anchor == ::Graphics.staticGet_VCENTER())) {
            this.logUtil.putF_3("Center", this, "scrollY");
            local diffY = ((::jint(terrainTiledLayer.getHeight_0() - displayInfo.getLastHeight_0())) / 2);
            this.move_2(0, diffY);
        } else {
            throw ::Exception().jinit_Exception_1("No Such Anchor Supported");
        }
    }
    

    function up_0() {
        local y = ::jint(this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() - 10);
        if (this.keepOnMapMinY_1(y)) {
            this.move_2(0, ::jint(-10));
        }
    }
    

    function down_0() {
        local y = ::jint(::jint(-this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) + 10);
        if (this.keepOnMapMaxY_1(y)) {
            this.move_2(0, 10);
        }
    }
    

    function right_0() {
        local x = ::jint(this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() + 10);
        if (this.keepOnMapMinX_1(x)) {
            this.move_2(10, 0);
        }
    }
    

    function left_0() {
        local x = ::jint(::jint(-this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) - 10);
        if (this.keepOnMapMaxX_1(x)) {
            this.move_2(::jint(-10), 0);
        }
    }
    

    function initInputProcessors_0() {
        { let jix1 = ::Canvas.staticGet_UP(); this.inputProcessorArray[jix1] = ::ScrollMapUpGameInputProcessor().jinit_ScrollMapUpGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_DOWN(); this.inputProcessorArray[jix1] = ::ScrollMapDownGameInputProcessor().jinit_ScrollMapDownGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM9(); this.inputProcessorArray[jix1] = ::ScrollMapRightGameInputProcessor().jinit_ScrollMapRightGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM7(); this.inputProcessorArray[jix1] = ::ScrollMapLeftGameInputProcessor().jinit_ScrollMapLeftGameInputProcessor_1(this) };
        ::GameInputProcessorUtil.init_1(this.inputProcessorArray);
    }
    

    function processInputKey_1(key) {
        this.inputProcessorArray[key].processEvent_2(::AllBinaryGameLayerManager.getNullInstance_0(), ::GameKeyEvent.staticGet_NONE());
    }
    

    function processInput_1(layerManager) {
        try {
            local size = this.inputList.size_0();
            local key = 0;
            for (local index = 0; (index < size); index++) {
                local gameKeyEvent = this.inputList.get_1(index);
                key = gameKeyEvent.getKey_0();
                this.processInputKey_1(key);
            }
            if (this.isSingleKeyProcessing) {
                this.clear_0();
            } else {
                this.update_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getSpecialHeight_0() {
        local terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        if ((terrainTiledLayer.getHeight_0() > displayInfo.getLastHeight_0())) {
            return ::jint(terrainTiledLayer.getHeight_0() - displayInfo.getLastHeight_0());
        } else {
            return ::jint(::jint(displayInfo.getLastHeight_0() - terrainTiledLayer.getHeight_0()) + terrainTiledLayer.getCellHeight_0());
        }
    }
    

    function getSpecialWidth_0() {
        local terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        if ((terrainTiledLayer.getWidth_0() > displayInfo.getLastWidth_0())) {
            return ::jint(terrainTiledLayer.getWidth_0() - displayInfo.getLastWidth_0());
        } else {
            return ::jint(::jint(displayInfo.getLastWidth_0() - terrainTiledLayer.getWidth_0()) + terrainTiledLayer.getCellWidth_0());
        }
    }
    

    function keepOnMapMaxY_1(newY) {
        local y = this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0();
        if ((y > ::jint(this.maxBottom + this.border))) {
            return false;
        } else {
            return true;
        }
    }
    

    function keepOnMapMinY_1(newY) {
        local y = this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0();
        if ((y < ::jint(-this.border))) {
            return false;
        } else {
            return true;
        }
    }
    

    function keepOnMapMaxX_1(newX) {
        local x = this.geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0();
        if ((x < ::jint(::jint(-this.maxRight) - this.border))) {
            return false;
        } else {
            return true;
        }
    }
    

    function keepOnMapMinX_1(newX) {
        local x = this.geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0();
        if ((x > this.border)) {
            return false;
        } else {
            return true;
        }
    }
}


