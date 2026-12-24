/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.graphics.displayable

::GameTickDisplayInfoSingleton <- class(::JObject) {
    static jclassname = "GameTickDisplayInfoSingleton";
    static jpackage = "org.allbinary.graphics.displayable";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameTickDisplayInfoSingleton"];
    displayInfoSingleton = null;
    lastWidth = 0;
    lastHeight = 0;
    lastHalfWidth = 0;
    lastHalfHeight = 0;

    function initFields_GameTickDisplayInfoSingleton() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.lastWidth = this.displayInfoSingleton.getLastWidth_0();
        this.lastHeight = this.displayInfoSingleton.getLastHeight_0();
        this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth_0();
        this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight_0();
    }

    function jinit_GameTickDisplayInfoSingleton_0() {
        if (::GameTickDisplayInfoSingleton.jclinitstate[0] != 3) ::jclinit(::GameTickDisplayInfoSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameTickDisplayInfoSingleton();
        return this;
    }
    function staticGet_instance() {
        if (::GameTickDisplayInfoSingleton.jclinitstate[0] != 3) {
            ::jclinit(::GameTickDisplayInfoSingleton);
            if (!("GameTickDisplayInfoSingleton.instance" in ::jstatic)) {
                ::jstatic["GameTickDisplayInfoSingleton.instance"] <- null;
                ::jstatic["GameTickDisplayInfoSingleton.instance"] <- ::GameTickDisplayInfoSingleton().jinit_GameTickDisplayInfoSingleton_0();
            }
        }
        return ::jstatic["GameTickDisplayInfoSingleton.instance"];
    }
    function staticSet_instance(value) {
        if (::GameTickDisplayInfoSingleton.jclinitstate[0] != 3) ::jclinit(::GameTickDisplayInfoSingleton);
        ::jstatic["GameTickDisplayInfoSingleton.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameTickDisplayInfoSingleton, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameTickDisplayInfoSingleton.staticGet_instance();
    }
    

    function update_0() {
        this.lastWidth = this.displayInfoSingleton.getLastWidth_0();
        this.lastHeight = this.displayInfoSingleton.getLastHeight_0();
        this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth_0();
        this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight_0();
    }
    

    function getLastWidth_0() {
        return this.lastWidth;
    }
    

    function getLastHeight_0() {
        return this.lastHeight;
    }
    

    function getLastHalfWidth_0() {
        return this.lastHalfWidth;
    }
    

    function getLastHalfHeight_0() {
        return this.lastHalfHeight;
    }
}


