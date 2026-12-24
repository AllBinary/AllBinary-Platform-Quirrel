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
// package org.allbinary.game.layer.special

::SpecialGameInputFactory <- class(::JObject) {
    static jclassname = "SpecialGameInputFactory";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    static jclinitstate = [0, "SpecialGameInputFactory"];

    function initFields_SpecialGameInputFactory() {
    }

    function jinit_SpecialGameInputFactory_0() {
        if (::SpecialGameInputFactory.jclinitstate[0] != 3) ::jclinit(::SpecialGameInputFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SpecialGameInputFactory();
        return this;
    }
    function staticGet_NO_SPECIAL_GAME_INPUT() {
        if (::SpecialGameInputFactory.jclinitstate[0] != 3) {
            ::jclinit(::SpecialGameInputFactory);
            if (!("SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT" in ::jstatic)) {
                ::jstatic["SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT"] <- null;
                ::jstatic["SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT"] <- ::SpecialGameInput().jinit_SpecialGameInput_0();
            }
        }
        return ::jstatic["SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT"];
    }
    function staticSet_NO_SPECIAL_GAME_INPUT(value) {
        if (::SpecialGameInputFactory.jclinitstate[0] != 3) ::jclinit(::SpecialGameInputFactory);
        ::jstatic["SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SpecialGameInputFactory, ["NO_SPECIAL_GAME_INPUT"]);
    }
}


