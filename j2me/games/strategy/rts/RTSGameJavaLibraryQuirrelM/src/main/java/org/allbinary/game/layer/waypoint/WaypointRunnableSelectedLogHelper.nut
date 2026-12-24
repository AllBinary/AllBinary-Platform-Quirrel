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

::WaypointRunnableSelectedLogHelper <- class(::WaypointRunnableLogHelper) {
    static jclassname = "WaypointRunnableSelectedLogHelper";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "WaypointRunnableSelectedLogHelper"];
    logUtil = null;
    commonStrings = null;

    function initFields_WaypointRunnableSelectedLogHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_WaypointRunnableSelectedLogHelper_0() {
        if (::WaypointRunnableSelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointRunnableSelectedLogHelper);
        ::WaypointRunnableLogHelper.jinit_WaypointRunnableLogHelper_0.call(this);
        this.initFields_WaypointRunnableSelectedLogHelper();
        return this;
    }
    function staticGet_instanceC() {
        if (::WaypointRunnableSelectedLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::WaypointRunnableSelectedLogHelper);
            if (!("WaypointRunnableSelectedLogHelper.instanceC" in ::jstatic)) {
                ::jstatic["WaypointRunnableSelectedLogHelper.instanceC"] <- null;
                ::jstatic["WaypointRunnableSelectedLogHelper.instanceC"] <- ::WaypointRunnableSelectedLogHelper().jinit_WaypointRunnableSelectedLogHelper_0();
            }
        }
        return ::jstatic["WaypointRunnableSelectedLogHelper.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::WaypointRunnableSelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointRunnableSelectedLogHelper);
        ::jstatic["WaypointRunnableSelectedLogHelper.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointRunnableSelectedLogHelper, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::WaypointRunnableSelectedLogHelper.staticGet_instanceC();
    }
    

    function start_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(this.commonStrings.START_RUNNABLE), "toString_0"), this, this.commonStrings.RUN);
    }
    

    function end_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(this.commonStrings.END_RUNNABLE), "toString_0"), this, this.commonStrings.RUN);
    }
}


