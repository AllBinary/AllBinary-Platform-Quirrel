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
// package org.allbinary.game.layer.drop

::DropLayerFactory <- class(::JObject) {
    static jclassname = "DropLayerFactory";
    static jpackage = "org.allbinary.game.layer.drop";
    static jinterfaces = " ";
    list = null;
    basicArrayListUtil = null;

    function initFields_DropLayerFactory() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
    }
    function staticGet_DROP_LAYER_FACTORY() {
        if (!("DropLayerFactory.DROP_LAYER_FACTORY" in ::jstatic)) {
            ::jstatic["DropLayerFactory.DROP_LAYER_FACTORY"] <- null;
            ::jstatic["DropLayerFactory.DROP_LAYER_FACTORY"] <- ::DropLayerFactory().jinit_DropLayerFactory_0();
        }
        return ::jstatic["DropLayerFactory.DROP_LAYER_FACTORY"];
    }
    function staticSet_DROP_LAYER_FACTORY(value) {
        ::jstatic["DropLayerFactory.DROP_LAYER_FACTORY"] <- value;
        return value;
    };
    

    function jinit_DropLayerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DropLayerFactory();
        return this;
    }
    

    function clear_0() {
        this.list.clear_0();
    }
    

    function getInstance_0() {
        return ::DropLayerFactory.staticGet_DROP_LAYER_FACTORY();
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
    

    function getList_0() {
        return this.list;
    }
}


