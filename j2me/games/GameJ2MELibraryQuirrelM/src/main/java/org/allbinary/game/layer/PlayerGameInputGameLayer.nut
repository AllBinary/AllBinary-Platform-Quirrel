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

::PlayerGameInputGameLayer <- class(::AllBinaryGameLayer) {
    static jclassname = "PlayerGameInputGameLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " PlayerGameInputCompositeInterface ";
    playerGameInput = null;

    function initFields_PlayerGameInputGameLayer() {
        ;
    }
    

    function jinit_PlayerGameInputGameLayer_1(playerInputId) {
        ::AllBinaryGameLayer.jinit_AllBinaryGameLayer_3.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, 0, 0), ::StaticViewPosition().jinit_StaticViewPosition_3(0, 0, 0));
        this.initFields_PlayerGameInputGameLayer();
        this.playerGameInput = ::PlayerGameInput().jinit_PlayerGameInput_3(this.getGameKeyEventList_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), playerInputId);
        local canvasStrings = ::CanvasStrings.getInstance_0();
        this.logUtil.putF_3("Danger Danger Danger: Should Not Be Called Except For Testing Input", this, canvasStrings.PAINT);
        return this;
    }
    

    function getPlayerGameInput_0() {
        return this.playerGameInput;
    }
    

    function initInputProcessors_0() {
    }
    

    function processInput_1(myManager) {
    }
    

    function paint_1(graphics) {
    }
}


