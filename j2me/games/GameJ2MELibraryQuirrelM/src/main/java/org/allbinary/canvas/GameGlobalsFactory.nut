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
// package org.allbinary.canvas

::GameGlobalsFactory <- class(::JObject) {
    static jclassname = "GameGlobalsFactory";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameGlobalsFactory"];
    newCanvas = false;
    newDisplaybleTime = 0;
    point = null;

    function initFields_GameGlobalsFactory() {
        this.newCanvas = true;
        this.newDisplaybleTime = ::Integer.staticGet_MIN_VALUE();
        this.point = ::PointFactory.getInstance_0().ZERO_ZERO;
    }

    function jinit_GameGlobalsFactory_0() {
        if (::GameGlobalsFactory.jclinitstate[0] != 3) ::jclinit(::GameGlobalsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameGlobalsFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GameGlobalsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameGlobalsFactory);
            if (!("GameGlobalsFactory.instance" in ::jstatic)) {
                ::jstatic["GameGlobalsFactory.instance"] <- null;
                ::jstatic["GameGlobalsFactory.instance"] <- ::GameGlobalsFactory().jinit_GameGlobalsFactory_0();
            }
        }
        return ::jstatic["GameGlobalsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameGlobalsFactory.jclinitstate[0] != 3) ::jclinit(::GameGlobalsFactory);
        ::jstatic["GameGlobalsFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameGlobalsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameGlobalsFactory.staticGet_instance();
    }
}


