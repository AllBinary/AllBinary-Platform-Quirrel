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

::PrimaryWaypointHelper <- class(::JObject) {
    static jclassname = "PrimaryWaypointHelper";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "PrimaryWaypointHelper"];
    waypointLayer = null;

    function initFields_PrimaryWaypointHelper() {
        this.waypointLayer = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
    }
    function staticGet_instance() {
        if (::PrimaryWaypointHelper.jclinitstate[0] != 3) {
            ::jclinit(::PrimaryWaypointHelper);
            if (!("PrimaryWaypointHelper.instance" in ::jstatic)) {
                ::jstatic["PrimaryWaypointHelper.instance"] <- null;
                ::jstatic["PrimaryWaypointHelper.instance"] <- ::PrimaryWaypointHelper().jinit_PrimaryWaypointHelper_0();
            }
        }
        return ::jstatic["PrimaryWaypointHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::PrimaryWaypointHelper.jclinitstate[0] != 3) ::jclinit(::PrimaryWaypointHelper);
        ::jstatic["PrimaryWaypointHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PrimaryWaypointHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PrimaryWaypointHelper.staticGet_instance();
    }
    

    function jinit_PrimaryWaypointHelper_0() {
        if (::PrimaryWaypointHelper.jclinitstate[0] != 3) ::jclinit(::PrimaryWaypointHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PrimaryWaypointHelper();
        return this;
    }
    

    function getWaypointLayer_0() {
        return this.waypointLayer;
    }
    

    function setWaypointLayer_1(waypointLayer) {
        this.waypointLayer = waypointLayer;
    }
}


