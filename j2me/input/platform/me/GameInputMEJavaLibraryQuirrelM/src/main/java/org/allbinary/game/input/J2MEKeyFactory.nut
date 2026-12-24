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

::J2MEKeyFactory <- class(::JObject) {
    static jclassname = "J2MEKeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "J2MEKeyFactory"];
    gameKeyFactory = null;

    function initFields_J2MEKeyFactory() {
        this.gameKeyFactory = ::GameKeyFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::J2MEKeyFactory.jclinitstate[0] != 3) {
            ::jclinit(::J2MEKeyFactory);
            if (!("J2MEKeyFactory.instance" in ::jstatic)) {
                ::jstatic["J2MEKeyFactory.instance"] <- null;
                ::jstatic["J2MEKeyFactory.instance"] <- ::J2MEKeyFactory().jinit_J2MEKeyFactory_0();
            }
        }
        return ::jstatic["J2MEKeyFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::J2MEKeyFactory.jclinitstate[0] != 3) ::jclinit(::J2MEKeyFactory);
        ::jstatic["J2MEKeyFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::J2MEKeyFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::J2MEKeyFactory.staticGet_instance();
    }
    

    function jinit_J2MEKeyFactory_0() {
        if (::J2MEKeyFactory.jclinitstate[0] != 3) ::jclinit(::J2MEKeyFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_J2MEKeyFactory();
        return this;
    }
    

    function init_0() {
        local gameKeyArray = [this.gameKeyFactory.DOWN, this.gameKeyFactory.FIRE, this.gameKeyFactory.GAME_A, this.gameKeyFactory.GAME_B, this.gameKeyFactory.GAME_C, this.gameKeyFactory.GAME_D, this.gameKeyFactory.KEY_NUM0, this.gameKeyFactory.KEY_NUM1, this.gameKeyFactory.KEY_NUM2, this.gameKeyFactory.KEY_NUM3, this.gameKeyFactory.KEY_NUM4, this.gameKeyFactory.KEY_NUM5, this.gameKeyFactory.KEY_NUM6, this.gameKeyFactory.KEY_NUM7, this.gameKeyFactory.KEY_NUM8, this.gameKeyFactory.KEY_NUM9, this.gameKeyFactory.KEY_POUND, this.gameKeyFactory.KEY_STAR, this.gameKeyFactory.LEFT, this.gameKeyFactory.LEVEL_DOWN, this.gameKeyFactory.LEVEL_UP, this.gameKeyFactory.NONE, this.gameKeyFactory.RIGHT, this.gameKeyFactory.UP];
        local inputFactory = ::InputFactory.getInstance_0();
        for (local index = gameKeyArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            inputFactory.add_2(gameKeyArray[index].getId_0(), gameKeyArray[index]);
        }
    }
    

    function isSubmission_1(input) {
        if ((input == this.gameKeyFactory.FIRE)) {
            return true;
        }
        return false;
    }
    

    function isDelete_1(input) {
        if ((input == this.gameKeyFactory.GAME_D)) {
            return true;
        }
        return false;
    }
    

    function isBackSpace_1(input) {
        return false;
    }
    

    function isUp_1(input) {
        if ((input == this.gameKeyFactory.UP)) {
            return true;
        }
        return false;
    }
    

    function isDown_1(input) {
        if ((input == this.gameKeyFactory.DOWN)) {
            return true;
        }
        return false;
    }
    

    function isLeft_1(input) {
        if ((input == this.gameKeyFactory.LEFT)) {
            return true;
        }
        return false;
    }
    

    function isRight_1(input) {
        if ((input == this.gameKeyFactory.RIGHT)) {
            return true;
        }
        return false;
    }
    

    function isEnter_1(input) {
        if ((input == this.gameKeyFactory.FIRE)) {
            return true;
        }
        return false;
    }
}


