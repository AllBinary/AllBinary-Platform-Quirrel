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
// package org.allbinary.game.input

::NullPlayerGameInputComposite <- class(::JObject) {
    static jclassname = "NullPlayerGameInputComposite";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " PlayerGameInputCompositeInterface ";

    function initFields_NullPlayerGameInputComposite() {
    }

    function jinit_NullPlayerGameInputComposite_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullPlayerGameInputComposite();
        return this;
    }
    function staticGet_NULL_PLAYER_GAME_INPUT_COMPOSITE() {
        if (!("NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE" in ::jstatic)) {
            ::jstatic["NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE"] <- null;
            ::jstatic["NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE"] <- ::NullPlayerGameInputComposite().jinit_NullPlayerGameInputComposite_0();
        }
        return ::jstatic["NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE"];
    }
    function staticSet_NULL_PLAYER_GAME_INPUT_COMPOSITE(value) {
        ::jstatic["NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE"] <- value;
        return value;
    };
    

    function getName_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function processInput_1(layerManager) {
    }
    

    function initInputProcessors_0() {
    }
    

    function getPlayerGameInput_0() {
        return ::NoPlayerGameInput.getInstance_0();
    }
}


