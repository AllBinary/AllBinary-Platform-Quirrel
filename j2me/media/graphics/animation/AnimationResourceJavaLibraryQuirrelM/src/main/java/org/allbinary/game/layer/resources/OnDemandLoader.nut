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
// package org.allbinary.game.layer.resources

::OnDemandLoader <- class(::JObject) {
    static jclassname = "OnDemandLoader";
    static jpackage = "org.allbinary.game.layer.resources";
    static jinterfaces = " ";
    onDemandResourcesFactory = null;
    gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = null;
    resourceAnimationInterfaceFactoryInterfaceFactory = null;

    function initFields_OnDemandLoader() {
        ;
        ;
        ;
    }
    

    function jinit_OnDemandLoader_3(onDemandResourcesFactory, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, resourceAnimationInterfaceFactoryInterfaceFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OnDemandLoader();
        this.onDemandResourcesFactory = onDemandResourcesFactory;
        this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
        this.resourceAnimationInterfaceFactoryInterfaceFactory = resourceAnimationInterfaceFactoryInterfaceFactory;
        return this;
    }
    

    function init_3(imageCache, level, loadingString) {
        local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
        if (::Features.getInstance_0().isFeature_1(::MainFeatureFactory.getInstance_0().LOAD_ALL)) {
            if (this.resourceAnimationInterfaceFactoryInterfaceFactory.isInitialized_0()) {
                return;
            }
            this.initAll_2(imageCache, loadingString);
        } else if ((level != resourceLoadingLevelFactory.LOAD_ALL.getLevel_0())) {
            local layerPlacementInterfaceBasicArrayListFactoryInterface = this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.getInstance_1(level);
            this.initLevel_4(layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString);
        }
    }
    

    function initAll_2(imageCache, loadingString) {
        local index = 0;
        local portion = 120;
        local onDemandResources = null;
        for (local onDemandIndex = this.onDemandResourcesFactory.size_0(); ((--onDemandIndex == -2147483649 ? (onDemandIndex += 4294967296) : onDemandIndex) >= 0); ) {
            onDemandResources = this.onDemandResourcesFactory.remove_1(onDemandIndex);
            if ((onDemandResources != ::OnDemandResources.staticGet_NULL_ON_DEMAND_RESOURCES())) {
                index = onDemandResources.initAt_5(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        }
    }
    

    function initLevel_4(layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local portion = 120;
        local index = 0;
        local onDemandArray = layerPlacementInterfaceBasicArrayListFactoryInterface.getOnDemandResources_0();
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(commonStrings.START).appendint_1(onDemandArray.len()), "toString_0"), this, "initLevel");
        local onDemandResources = null;
        for (local onDemandIndex = onDemandArray.len(); ((--onDemandIndex == -2147483649 ? (onDemandIndex += 4294967296) : onDemandIndex) >= 0); ) {
            onDemandResources = this.onDemandResourcesFactory.remove_1(onDemandArray[onDemandIndex]);
            if ((onDemandResources != ::OnDemandResources.staticGet_NULL_ON_DEMAND_RESOURCES())) {
                index = onDemandResources.initAt_5(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        }
    }
}


