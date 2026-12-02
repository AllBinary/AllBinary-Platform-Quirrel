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
// package org.allbinary.game

::PlayerType <- class(::JObject) {
    static jclassname = "PlayerType";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    id = 0;
    name = null;

    function initFields_PlayerType() {
        ;
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_PlayerType_2(name, value) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlayerType();
        this.name = name;
        this.id = value;
        return this;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function toString_0() {
        return this.getName_0();
    }
}


