/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form

::PlayersSingletonFactory <- class(::JObject) {
    static jclassname = "PlayersSingletonFactory";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";

    function initFields_PlayersSingletonFactory() {
    }

    function jinit_PlayersSingletonFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlayersSingletonFactory();
        return this;
    }
    function staticGet_total() {
        if (!("PlayersSingletonFactory.total" in ::jstatic)) {
            ::jstatic["PlayersSingletonFactory.total"] <- 0;
            ::jstatic["PlayersSingletonFactory.total"] <- 0;
        }
        return ::jstatic["PlayersSingletonFactory.total"];
    }
    function staticSet_total(value) {
        ::jstatic["PlayersSingletonFactory.total"] <- value;
        return value;
    };
}


