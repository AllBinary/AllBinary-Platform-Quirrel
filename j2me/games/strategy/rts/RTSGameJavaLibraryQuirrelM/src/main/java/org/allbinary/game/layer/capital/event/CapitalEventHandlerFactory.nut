/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.capital.event

::CapitalEventHandlerFactory <- class(::JObject) {
    static jclassname = "CapitalEventHandlerFactory";
    static jpackage = "org.allbinary.game.layer.capital.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "CapitalEventHandlerFactory"];

    function initFields_CapitalEventHandlerFactory() {
    }

    function jinit_CapitalEventHandlerFactory_0() {
        if (::CapitalEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::CapitalEventHandlerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CapitalEventHandlerFactory();
        return this;
    }
    function staticGet_capitalEventHandlerArray() {
        if (::CapitalEventHandlerFactory.jclinitstate[0] != 3) {
            ::jclinit(::CapitalEventHandlerFactory);
            if (!("CapitalEventHandlerFactory.capitalEventHandlerArray" in ::jstatic)) {
                ::jstatic["CapitalEventHandlerFactory.capitalEventHandlerArray"] <- null;
                ::jstatic["CapitalEventHandlerFactory.capitalEventHandlerArray"] <- ::jnewarray(10, null);
            }
        }
        return ::jstatic["CapitalEventHandlerFactory.capitalEventHandlerArray"];
    }
    function staticSet_capitalEventHandlerArray(value) {
        if (::CapitalEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::CapitalEventHandlerFactory);
        ::jstatic["CapitalEventHandlerFactory.capitalEventHandlerArray"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CapitalEventHandlerFactory, ["capitalEventHandlerArray"]);
        {
        for (local index = ::jint(::CapitalEventHandlerFactory.staticGet_capitalEventHandlerArray().len() - 1); (index >= 0); index--) {
            ::CapitalEventHandlerFactory.staticGet_capitalEventHandlerArray()[index] = ::CapitalEventHandler().jinit_CapitalEventHandler_0();
        }
        }
    }
    
    

    function getInstance_1(groupInterface) {
        if (::CapitalEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::CapitalEventHandlerFactory);
        local groupId = ::jint(groupInterface.getGroupId_0());
        return ::CapitalEventHandlerFactory.staticGet_capitalEventHandlerArray()[groupId];
    }
    

    function removeAll_0() {
        if (::CapitalEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::CapitalEventHandlerFactory);
        for (local index = ::jint(::CapitalEventHandlerFactory.staticGet_capitalEventHandlerArray().len() - 1); (index >= 0); index--) {
            ::CapitalEventHandlerFactory.staticGet_capitalEventHandlerArray()[index].removeAllListeners_0();
        }
    }
}


