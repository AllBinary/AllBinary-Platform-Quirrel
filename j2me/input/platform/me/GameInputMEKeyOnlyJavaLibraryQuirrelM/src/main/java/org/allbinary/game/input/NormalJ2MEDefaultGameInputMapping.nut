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

::NormalJ2MEDefaultGameInputMapping <- class(::PersistentInputMapping) {
    static jclassname = "NormalJ2MEDefaultGameInputMapping";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_NormalJ2MEDefaultGameInputMapping() {
    }
    

    function jinit_NormalJ2MEDefaultGameInputMapping_0() {
        ::PersistentInputMapping.jinit_PersistentInputMapping_1.call(this, ::GamePersistanceStrings.getInstance_0().DEFAULT_INPUT_MAPPING_RECORD_ID);
        this.initFields_NormalJ2MEDefaultGameInputMapping();
        local inputToGameKeyMapping = this.getInputMapping_0();
        local gameKeyFactory = ::GameKeyFactory.getInstance_0();
        inputToGameKeyMapping.add_2(gameKeyFactory.UP, gameKeyFactory.KEY_NUM2);
        inputToGameKeyMapping.add_2(gameKeyFactory.LEFT, gameKeyFactory.KEY_NUM4);
        inputToGameKeyMapping.add_2(gameKeyFactory.RIGHT, gameKeyFactory.KEY_NUM6);
        inputToGameKeyMapping.add_2(gameKeyFactory.DOWN, gameKeyFactory.KEY_NUM8);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM1, gameKeyFactory.GAME_A);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM3, gameKeyFactory.GAME_B);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM7, gameKeyFactory.GAME_C);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM9, gameKeyFactory.GAME_D);
        inputToGameKeyMapping.add_2(gameKeyFactory.LEVEL_DOWN, gameKeyFactory.LEVEL_DOWN);
        inputToGameKeyMapping.add_2(gameKeyFactory.LEVEL_UP, gameKeyFactory.LEVEL_UP);
        inputToGameKeyMapping.add_2(gameKeyFactory.UP, gameKeyFactory.UP);
        inputToGameKeyMapping.add_2(gameKeyFactory.DOWN, gameKeyFactory.DOWN);
        inputToGameKeyMapping.add_2(gameKeyFactory.LEFT, gameKeyFactory.LEFT);
        inputToGameKeyMapping.add_2(gameKeyFactory.RIGHT, gameKeyFactory.RIGHT);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_POUND, gameKeyFactory.KEY_POUND);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_STAR, gameKeyFactory.KEY_STAR);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM1, gameKeyFactory.KEY_NUM1);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM3, gameKeyFactory.KEY_NUM3);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM5, gameKeyFactory.KEY_NUM5);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM7, gameKeyFactory.KEY_NUM7);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM9, gameKeyFactory.KEY_NUM9);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM0, gameKeyFactory.KEY_NUM0);
        inputToGameKeyMapping.add_2(gameKeyFactory.KEY_NUM1, gameKeyFactory.FIRE);
        return this;
    }
}


