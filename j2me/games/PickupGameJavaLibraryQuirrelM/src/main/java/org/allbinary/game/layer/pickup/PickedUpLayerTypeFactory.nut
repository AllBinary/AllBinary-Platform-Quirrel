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
// package org.allbinary.game.layer.pickup

::PickedUpLayerTypeFactory <- class(::JObject) {
    static jclassname = "PickedUpLayerTypeFactory";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " ";
    NONE = null;
    BEAM = null;
    MINE = null;
    PROJECTILE = null;
    ENHANCEMENT = null;
    MORPH = null;
    PART = null;
    HEAL = null;
    LIFE = null;
    POINTS = null;

    function initFields_PickedUpLayerTypeFactory() {
        this.NONE = ::PickedUpLayerType().jinit_PickedUpLayerType_1(::StringUtil.getInstance_0().NULL_STRING);
        this.BEAM = ::PickedUpLayerType().jinit_PickedUpLayerType_1("BEAM");
        this.MINE = ::PickedUpLayerType().jinit_PickedUpLayerType_1("MINE");
        this.PROJECTILE = ::PickedUpLayerType().jinit_PickedUpLayerType_1("PROJECTILE");
        this.ENHANCEMENT = ::PickedUpLayerType().jinit_PickedUpLayerType_1("Enhancement");
        this.MORPH = ::PickedUpLayerType().jinit_PickedUpLayerType_1("Morph");
        this.PART = ::PickedUpLayerType().jinit_PickedUpLayerType_1("Part");
        this.HEAL = ::PickedUpLayerType().jinit_PickedUpLayerType_1("Heal");
        this.LIFE = ::PickedUpLayerType().jinit_PickedUpLayerType_1("Life");
        this.POINTS = ::PickedUpLayerType().jinit_PickedUpLayerType_1("Points");
    }

    function jinit_PickedUpLayerTypeFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PickedUpLayerTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("PickedUpLayerTypeFactory.instance" in ::jstatic)) {
            ::jstatic["PickedUpLayerTypeFactory.instance"] <- null;
            ::jstatic["PickedUpLayerTypeFactory.instance"] <- ::PickedUpLayerTypeFactory().jinit_PickedUpLayerTypeFactory_0();
        }
        return ::jstatic["PickedUpLayerTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PickedUpLayerTypeFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PickedUpLayerTypeFactory.staticGet_instance();
    }
}


