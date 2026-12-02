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
// package org.allbinary.game.input.mapping

::GameInputMapping <- class(::JObject) {
    static jclassname = "GameInputMapping";
    static jpackage = "org.allbinary.game.input.mapping";
    static jinterfaces = " ";
    name = null;
    gameKey = null;

    function initFields_GameInputMapping() {
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.gameKey = ::GameKey.staticGet_NULL_GAME_KEY();
    }
    

    function jinit_GameInputMapping_2(name, gameKey) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInputMapping();
        this.setName_1(name);
        this.setGameKey_1(gameKey);
        return this;
    }
    

    function setGameKey_1(gameKey) {
        this.gameKey = gameKey;
    }
    

    function getGameKey_0() {
        return this.gameKey;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getName_0() {
        return this.name;
    }
}


