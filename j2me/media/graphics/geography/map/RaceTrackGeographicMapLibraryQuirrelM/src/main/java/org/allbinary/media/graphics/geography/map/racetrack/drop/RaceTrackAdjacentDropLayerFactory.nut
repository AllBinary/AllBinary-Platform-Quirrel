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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

::RaceTrackAdjacentDropLayerFactory <- class(::JObject) {
    static jclassname = "RaceTrackAdjacentDropLayerFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack.drop";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceTrackAdjacentDropLayerFactory"];
    list = null;
    basicArrayListUtil = null;

    function initFields_RaceTrackAdjacentDropLayerFactory() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
    }
    function staticGet_DROP_LAYER_FACTORY() {
        if (::RaceTrackAdjacentDropLayerFactory.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackAdjacentDropLayerFactory);
            if (!("RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY" in ::jstatic)) {
                ::jstatic["RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY"] <- null;
                ::jstatic["RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY"] <- ::RaceTrackAdjacentDropLayerFactory().jinit_RaceTrackAdjacentDropLayerFactory_0();
            }
        }
        return ::jstatic["RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY"];
    }
    function staticSet_DROP_LAYER_FACTORY(value) {
        if (::RaceTrackAdjacentDropLayerFactory.jclinitstate[0] != 3) ::jclinit(::RaceTrackAdjacentDropLayerFactory);
        ::jstatic["RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceTrackAdjacentDropLayerFactory, ["DROP_LAYER_FACTORY"]);
    }
    

    function jinit_RaceTrackAdjacentDropLayerFactory_0() {
        if (::RaceTrackAdjacentDropLayerFactory.jclinitstate[0] != 3) ::jclinit(::RaceTrackAdjacentDropLayerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTrackAdjacentDropLayerFactory();
        return this;
    }
    

    function clear_0() {
        this.list.clear_0();
    }
    

    function getInstance_0() {
        return ::RaceTrackAdjacentDropLayerFactory.staticGet_DROP_LAYER_FACTORY();
    }
    

    function getSize_0() {
        return this.list.size_0();
    }
    

    function getRandomInstance_0() {
        return this.basicArrayListUtil.getRandom_1(this.list);
    }
    

    function add_1(layerInterfaceFactoryInterface) {
        this.list.add_1(layerInterfaceFactoryInterface);
    }
}


