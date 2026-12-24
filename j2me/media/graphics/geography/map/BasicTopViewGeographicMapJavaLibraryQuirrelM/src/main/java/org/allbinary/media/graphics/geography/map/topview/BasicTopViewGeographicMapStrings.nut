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
// package org.allbinary.media.graphics.geography.map.topview

::BasicTopViewGeographicMapStrings <- class(::JObject) {
    static jclassname = "BasicTopViewGeographicMapStrings";
    static jpackage = "org.allbinary.media.graphics.geography.map.topview";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicTopViewGeographicMapStrings"];
    DEFAULT = null;
    OTHER = null;
    WALL = null;
    OFF_MAP = null;
    FLOOR = null;
    DOOR = null;
    STAIRS_UP = null;
    STAIRS_DOWN = null;

    function initFields_BasicTopViewGeographicMapStrings() {
        this.DEFAULT = "Default";
        this.OTHER = "Other";
        this.WALL = "Wall";
        this.OFF_MAP = "OffMap";
        this.FLOOR = "Floor";
        this.DOOR = "Door";
        this.STAIRS_UP = "StairsUp";
        this.STAIRS_DOWN = "StairsDown";
    }

    function jinit_BasicTopViewGeographicMapStrings_0() {
        if (::BasicTopViewGeographicMapStrings.jclinitstate[0] != 3) ::jclinit(::BasicTopViewGeographicMapStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicTopViewGeographicMapStrings();
        return this;
    }
    function staticGet_instance() {
        if (::BasicTopViewGeographicMapStrings.jclinitstate[0] != 3) {
            ::jclinit(::BasicTopViewGeographicMapStrings);
            if (!("BasicTopViewGeographicMapStrings.instance" in ::jstatic)) {
                ::jstatic["BasicTopViewGeographicMapStrings.instance"] <- null;
                ::jstatic["BasicTopViewGeographicMapStrings.instance"] <- ::BasicTopViewGeographicMapStrings().jinit_BasicTopViewGeographicMapStrings_0();
            }
        }
        return ::jstatic["BasicTopViewGeographicMapStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicTopViewGeographicMapStrings.jclinitstate[0] != 3) ::jclinit(::BasicTopViewGeographicMapStrings);
        ::jstatic["BasicTopViewGeographicMapStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicTopViewGeographicMapStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicTopViewGeographicMapStrings.staticGet_instance();
    }
}


