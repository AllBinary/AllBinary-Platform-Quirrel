/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

::PlayerTopViewCharacterBehavior <- class(::TopViewCharacterBehavior) {
    static jclassname = "PlayerTopViewCharacterBehavior";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_PlayerTopViewCharacterBehavior() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_PlayerTopViewCharacterBehavior_0() {
        ::TopViewCharacterBehavior.jinit_TopViewCharacterBehavior_0.call(this);
        this.initFields_PlayerTopViewCharacterBehavior();
        return this;
    }
    

    function terrainEvent_6(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition) {
        ::TrackingEventHandler.getInstance_0().fireEvent_1(::TrackingEventCircularStaticPool.getInstance_0().getNextInstance_1(layer));
    }
    

    function terrainMove_4(layer, geographicMapInterfaceArray, x, y) {
        local basicGeographicMapUtil = ::BasicGeographicMapUtil.getInstance_0();
        basicGeographicMapUtil.setPosition_3(geographicMapInterfaceArray, x, y);
    }
    

    function moveIfOnScreen_3(layer, ax, ay) {
    }
    

    function isTiledLayerMoveable_3(terrainTiledLayer, x, y) {
        return ((((::jint(terrainTiledLayer.getXP_0() + ::DisplayInfoSingleton.getInstance_0().getLastWidth_0()) < terrainTiledLayer.getWidth_0()) || (x < 0))) && (((terrainTiledLayer.getXP_0() > 0) || (x > 0))));
    }
}


