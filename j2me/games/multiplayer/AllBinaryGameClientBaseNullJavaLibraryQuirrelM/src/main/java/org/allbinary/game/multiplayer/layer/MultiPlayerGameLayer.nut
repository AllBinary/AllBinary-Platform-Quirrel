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
// package org.allbinary.game.multiplayer.layer

::MultiPlayerGameLayer <- class(::CollidableDestroyableDamageableLayer) {
    static jclassname = "MultiPlayerGameLayer";
    static jpackage = "org.allbinary.game.multiplayer.layer";
    static jinterfaces = " MultiPlayerGameLayerInterface ";

    function initFields_MultiPlayerGameLayer() {
    }
    

    function jinit_MultiPlayerGameLayer_5(remoteInfo, groupInterface, name, layerInfo, viewPosition) {
        ::CollidableDestroyableDamageableLayer.jinit_CollidableDestroyableDamageableLayer_4.call(this, groupInterface, name, layerInfo, viewPosition);
        this.initFields_MultiPlayerGameLayer();
        return this;
    }
    

    function getMultiplayerBehavior_0() {
        return ::MultiplayerBehavior.staticGet_NULL_MULTIPLAYER_BEHAVIOR();
    }
    

    function setPingInfo_1(show) {
    }
    

    function setFiring_1(firing) {
    }
    

    function getFiring_0() {
        return 0;
    }
}


