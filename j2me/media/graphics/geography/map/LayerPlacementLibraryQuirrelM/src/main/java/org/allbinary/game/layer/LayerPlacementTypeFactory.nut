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
// package org.allbinary.game.layer

::LayerPlacementTypeFactory <- class(::JObject) {
    static jclassname = "LayerPlacementTypeFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerPlacementTypeFactory"];
    MAP = null;
    LEFT = null;
    DOWN = null;
    UP = null;
    RIGHT = null;

    function initFields_LayerPlacementTypeFactory() {
        this.MAP = ::LayerPlacementType().jinit_LayerPlacementType_1(::Integer.staticGet_MAX_VALUE());
        this.LEFT = ::LayerPlacementType().jinit_LayerPlacementType_1(::DirectionFactory.getInstance_0().LEFT.getValue_0());
        this.DOWN = ::LayerPlacementType().jinit_LayerPlacementType_1(::DirectionFactory.getInstance_0().DOWN.getValue_0());
        this.UP = ::LayerPlacementType().jinit_LayerPlacementType_1(::DirectionFactory.getInstance_0().UP.getValue_0());
        this.RIGHT = ::LayerPlacementType().jinit_LayerPlacementType_1(::DirectionFactory.getInstance_0().RIGHT.getValue_0());
    }

    function jinit_LayerPlacementTypeFactory_0() {
        if (::LayerPlacementTypeFactory.jclinitstate[0] != 3) ::jclinit(::LayerPlacementTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerPlacementTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::LayerPlacementTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::LayerPlacementTypeFactory);
            if (!("LayerPlacementTypeFactory.instance" in ::jstatic)) {
                ::jstatic["LayerPlacementTypeFactory.instance"] <- null;
                ::jstatic["LayerPlacementTypeFactory.instance"] <- ::LayerPlacementTypeFactory().jinit_LayerPlacementTypeFactory_0();
            }
        }
        return ::jstatic["LayerPlacementTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerPlacementTypeFactory.jclinitstate[0] != 3) ::jclinit(::LayerPlacementTypeFactory);
        ::jstatic["LayerPlacementTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerPlacementTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LayerPlacementTypeFactory.staticGet_instance();
    }
}


