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
// package org.allbinary.game.layer.unit

::UnitItemArrayFactory <- class(::JObject) {
    static jclassname = "UnitItemArrayFactory";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ItemArraySingletonFactoryInterface ";
    static jclinitstate = [0, "UnitItemArrayFactory"];
    commonSeps = null;
    basicColor = null;
    resources = null;

    function initFields_UnitItemArrayFactory() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        ;
    }
    function staticGet_ITEMS() {
        if (::UnitItemArrayFactory.jclinitstate[0] != 3) {
            ::jclinit(::UnitItemArrayFactory);
            if (!("UnitItemArrayFactory.ITEMS" in ::jstatic)) {
                ::jstatic["UnitItemArrayFactory.ITEMS"] <- null;
                ::jstatic["UnitItemArrayFactory.ITEMS"] <- ::CustomItemUtil.getInstance_0().CUSTOM_ITEM_ARRAY;
            }
        }
        return ::jstatic["UnitItemArrayFactory.ITEMS"];
    }
    function staticSet_ITEMS(value) {
        if (::UnitItemArrayFactory.jclinitstate[0] != 3) ::jclinit(::UnitItemArrayFactory);
        ::jstatic["UnitItemArrayFactory.ITEMS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UnitItemArrayFactory, ["ITEMS"]);
    }
    

    function jinit_UnitItemArrayFactory_1(resources) {
        if (::UnitItemArrayFactory.jclinitstate[0] != 3) ::jclinit(::UnitItemArrayFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UnitItemArrayFactory();
        this.resources = resources;
        return this;
    }
    

    function createFlagItem_2(flagResources, layerInterfaceFactoryInterface) {
        local name = flagResources.NAME;
        local index = ::jcall(name, "indexOf_1", this.commonSeps.SPACE);
        if ((index >= 0)) {
            name = ::jcall(name, "substring_1", index);
        }
        return this.createNamedFlagItem_3(flagResources, name, layerInterfaceFactoryInterface);
    }
    

    function createNamedFlagItem_3(flagResources, name, layerInterfaceFactoryInterface) {
        local IMAGE_CACHE = ::GameFeatureImageCacheFactory.getInstance_0();
        local image = IMAGE_CACHE.getWithKey_1(flagResources.RESOURCE_ICON);
        local item = ::LayerInterfaceFactoryImageItem().jinit_LayerInterfaceFactoryImageItem_7(name, image, ::jinheritedstatic(::LcduiImageItem, "LAYOUT_DEFAULT"), flagResources.NAME, this.basicColor, [::RTSLayerTextAnimation().jinit_RTSLayerTextAnimation_2(::RTSGameStrings.getInstance_0().DRAGGABLE, image)], layerInterfaceFactoryInterface);
        return item;
    }
    

    function getItems_0() {
        return ::UnitItemArrayFactory.staticGet_ITEMS();
    }
    

    function getResources_0() {
        return this.resources;
    }
    

    function indexOf_1(basicGameResources) {
        for (local index = ::jint(this.resources.len() - 1); (index >= 0); index--) {
            if ((this.resources[index] == basicGameResources)) {
                return index;
            }
        }
        return ::jint(-1);
    }
}


