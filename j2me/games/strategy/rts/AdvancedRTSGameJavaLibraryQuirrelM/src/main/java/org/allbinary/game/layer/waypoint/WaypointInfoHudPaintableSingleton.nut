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
// package org.allbinary.game.layer.waypoint

::WaypointInfoHudPaintableSingleton <- class(::JObject) {
    static jclassname = "WaypointInfoHudPaintableSingleton";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "WaypointInfoHudPaintableSingleton"];

    function initFields_WaypointInfoHudPaintableSingleton() {
    }

    function jinit_WaypointInfoHudPaintableSingleton_0() {
        if (::WaypointInfoHudPaintableSingleton.jclinitstate[0] != 3) ::jclinit(::WaypointInfoHudPaintableSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointInfoHudPaintableSingleton();
        return this;
    }
    function staticGet_instance() {
        if (::WaypointInfoHudPaintableSingleton.jclinitstate[0] != 3) {
            ::jclinit(::WaypointInfoHudPaintableSingleton);
            if (!("WaypointInfoHudPaintableSingleton.instance" in ::jstatic)) {
                ::jstatic["WaypointInfoHudPaintableSingleton.instance"] <- null;
                ::jstatic["WaypointInfoHudPaintableSingleton.instance"] <- ::WaypointInfoHudPaintable().jinit_WaypointInfoHudPaintable_0();
            }
        }
        return ::jstatic["WaypointInfoHudPaintableSingleton.instance"];
    }
    function staticSet_instance(value) {
        if (::WaypointInfoHudPaintableSingleton.jclinitstate[0] != 3) ::jclinit(::WaypointInfoHudPaintableSingleton);
        ::jstatic["WaypointInfoHudPaintableSingleton.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointInfoHudPaintableSingleton, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WaypointInfoHudPaintableSingleton.staticGet_instance();
    }
}


