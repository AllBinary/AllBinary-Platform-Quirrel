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

::AllBinaryGameLayerManager <- class(::AllBinaryLayerManager) {
    static jclassname = "AllBinaryGameLayerManager";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinaryGameLayerManager"];
    backgroundBasicColor = null;
    foregroundBasicColor = null;
    gameInfo = null;
    playerGameInputCompositeInterface = null;

    function initFields_AllBinaryGameLayerManager() {
        ;
        ;
        ;
        this.playerGameInputCompositeInterface = ::NullPlayerGameInputComposite.staticGet_NULL_PLAYER_GAME_INPUT_COMPOSITE();
    }
    function staticGet_NULL_ALLBINARY_LAYER_MANAGER() {
        if (::AllBinaryGameLayerManager.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryGameLayerManager);
            if (!("AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER" in ::jstatic)) {
                ::jstatic["AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER"] <- null;
                ::jstatic["AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER"];
    }
    function staticSet_NULL_ALLBINARY_LAYER_MANAGER(value) {
        if (::AllBinaryGameLayerManager.jclinitstate[0] != 3) ::jclinit(::AllBinaryGameLayerManager);
        ::jstatic["AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (::AllBinaryGameLayerManager.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryGameLayerManager);
            if (!("AllBinaryGameLayerManager.ID" in ::jstatic)) {
                ::jstatic["AllBinaryGameLayerManager.ID"] <- null;
                ::jstatic["AllBinaryGameLayerManager.ID"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(22);
            }
        }
        return ::jstatic["AllBinaryGameLayerManager.ID"];
    }
    function staticSet_ID(value) {
        if (::AllBinaryGameLayerManager.jclinitstate[0] != 3) ::jclinit(::AllBinaryGameLayerManager);
        ::jstatic["AllBinaryGameLayerManager.ID"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryGameLayerManager, ["NULL_ALLBINARY_LAYER_MANAGER", "ID"]);
    }
    

    function getNullInstance_0() {
        if (::AllBinaryGameLayerManager.jclinitstate[0] != 3) ::jclinit(::AllBinaryGameLayerManager);
        if ((::AllBinaryGameLayerManager.staticGet_NULL_ALLBINARY_LAYER_MANAGER() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::AllBinaryGameLayerManager.staticSet_NULL_ALLBINARY_LAYER_MANAGER(::AllBinaryGameLayerManager().jinit_AllBinaryGameLayerManager_3(::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE, ::GameInfo.staticGet_NONE()));
        }
        return ::AllBinaryGameLayerManager.staticGet_NULL_ALLBINARY_LAYER_MANAGER();
    }
    

    function jinit_AllBinaryGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo) {
        if (::AllBinaryGameLayerManager.jclinitstate[0] != 3) ::jclinit(::AllBinaryGameLayerManager);
        ::AllBinaryLayerManager.jinit_AllBinaryLayerManager_0.call(this);
        this.initFields_AllBinaryGameLayerManager();
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        local itemColorFactory = ::ItemColorFactory.getInstance_0();
        itemColorFactory.INVERT_PAINT = ::jcall(this.backgroundBasicColor, "intValue_0");
        itemColorFactory.PAINT = ::jcall(this.foregroundBasicColor, "intValue_0");
        this.gameInfo = gameInfo;
        return this;
    }
    

    function getLayerManager_0() {
        return this;
    }
    

    function init_0() {
    }
    

    function getBackgroundBasicColor_0() {
        return this.backgroundBasicColor;
    }
    

    function setBackgroundBasicColor_1(backgroundBasicColor) {
        this.backgroundBasicColor = backgroundBasicColor;
        { let jso1 = ::ItemColorFactory.getInstance_0(); jso1.INVERT_PAINT = ::jcall(this.backgroundBasicColor, "intValue_0") };
    }
    

    function getForegroundBasicColor_0() {
        return this.foregroundBasicColor;
    }
    

    function setForegroundBasicColor_1(foregroundBasicColor) {
        this.foregroundBasicColor = foregroundBasicColor;
        { let jso1 = ::ItemColorFactory.getInstance_0(); jso1.PAINT = ::jcall(this.foregroundBasicColor, "intValue_0") };
    }
    

    function getGameInfo_0() {
        return this.gameInfo;
    }
    

    function setGameInfo_1(gameInfo) {
        this.gameInfo = gameInfo;
    }
    

    function setLayerProcessorList_1(list) {
        local layerProcessorInterfaceArray = ::jnewarray(list.size_0(), null);
        local size = layerProcessorInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            layerProcessorInterfaceArray[index] = list.objectArray[index];
        }
        this.setLayerProcessorArray_1(layerProcessorInterfaceArray);
    }
    

    function setPlayerGameInputCompositeInterface_1(playerGameInputCompositeInterface) {
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface;
    }
    

    function getPlayerGameInputCompositeInterface_0() {
        return this.playerGameInputCompositeInterface;
    }
}


