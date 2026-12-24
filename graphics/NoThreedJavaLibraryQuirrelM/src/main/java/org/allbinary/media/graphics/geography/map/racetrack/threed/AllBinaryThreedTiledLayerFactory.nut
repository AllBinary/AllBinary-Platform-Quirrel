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
// package org.allbinary.media.graphics.geography.map.racetrack.threed

::AllBinaryThreedTiledLayerFactory <- class(::JObject) {
    static jclassname = "AllBinaryThreedTiledLayerFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack.threed";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinaryThreedTiledLayerFactory"];

    function initFields_AllBinaryThreedTiledLayerFactory() {
    }

    function jinit_AllBinaryThreedTiledLayerFactory_0() {
        if (::AllBinaryThreedTiledLayerFactory.jclinitstate[0] != 3) ::jclinit(::AllBinaryThreedTiledLayerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryThreedTiledLayerFactory();
        return this;
    }
    function staticGet_instance() {
        if (::AllBinaryThreedTiledLayerFactory.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryThreedTiledLayerFactory);
            if (!("AllBinaryThreedTiledLayerFactory.instance" in ::jstatic)) {
                ::jstatic["AllBinaryThreedTiledLayerFactory.instance"] <- null;
                ::jstatic["AllBinaryThreedTiledLayerFactory.instance"] <- ::AllBinaryThreedTiledLayerFactory().jinit_AllBinaryThreedTiledLayerFactory_0();
            }
        }
        return ::jstatic["AllBinaryThreedTiledLayerFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AllBinaryThreedTiledLayerFactory.jclinitstate[0] != 3) ::jclinit(::AllBinaryThreedTiledLayerFactory);
        ::jstatic["AllBinaryThreedTiledLayerFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryThreedTiledLayerFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AllBinaryThreedTiledLayerFactory.staticGet_instance();
    }
    

    function getInstance_2(raceTrackInfo, raceTrackData) {
        throw ::Exception().jinit_Exception_1("No Threed");
    }
}


