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
// package org.allbinary.game.layer.waypoint

::WaypointRunnableLogHelper <- class(::JObject) {
    static jclassname = "WaypointRunnableLogHelper";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "WaypointRunnableLogHelper"];

    function initFields_WaypointRunnableLogHelper() {
    }

    function jinit_WaypointRunnableLogHelper_0() {
        if (::WaypointRunnableLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointRunnableLogHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointRunnableLogHelper();
        return this;
    }
    function staticGet_instance() {
        if (::WaypointRunnableLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::WaypointRunnableLogHelper);
            if (!("WaypointRunnableLogHelper.instance" in ::jstatic)) {
                ::jstatic["WaypointRunnableLogHelper.instance"] <- null;
                ::jstatic["WaypointRunnableLogHelper.instance"] <- ::WaypointRunnableLogHelper().jinit_WaypointRunnableLogHelper_0();
            }
        }
        return ::jstatic["WaypointRunnableLogHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::WaypointRunnableLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointRunnableLogHelper);
        ::jstatic["WaypointRunnableLogHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointRunnableLogHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WaypointRunnableLogHelper.staticGet_instance();
    }
    

    function start_1(pathFindingLayerInterface) {
    }
    

    function end_1(pathFindingLayerInterface) {
    }
}


