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
// package org.allbinary.game.init

::BaseGameInitialization <- class(::JObject) {
    static jclassname = "BaseGameInitialization";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " GameInitializationInterface ";
    static jclinitstate = [0, "BaseGameInitialization"];
    resourceInitializationArray = null;
    portion = 0;
    initialized = false;
    EARLY_RESOURCES = 0;
    GAME_RESOURCES = 0;
    EARLY_CHANGABLE_RESOURCES = 0;
    GAME_CHANGABLE_RESOURCES = 0;
    gameInitialized = false;
    allLoaded = false;

    function initFields_BaseGameInitialization() {
        ;
        ;
        ;
        this.EARLY_RESOURCES = 0;
        this.GAME_RESOURCES = 1;
        this.EARLY_CHANGABLE_RESOURCES = 2;
        this.GAME_CHANGABLE_RESOURCES = 3;
        ;
        ;
    }
    function staticGet_NULL_BASE_GAME_INITIALIZATION() {
        if (::BaseGameInitialization.jclinitstate[0] != 3) {
            ::jclinit(::BaseGameInitialization);
            if (!("BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION" in ::jstatic)) {
                ::jstatic["BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION"] <- null;
                ::jstatic["BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION"] <- ::BaseGameInitialization().jinit_BaseGameInitialization_2(::jnewarray(0, null), 0);
            }
        }
        return ::jstatic["BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION"];
    }
    function staticSet_NULL_BASE_GAME_INITIALIZATION(value) {
        if (::BaseGameInitialization.jclinitstate[0] != 3) ::jclinit(::BaseGameInitialization);
        ::jstatic["BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BaseGameInitialization, ["NULL_BASE_GAME_INITIALIZATION"]);
    }
    

    function jinit_BaseGameInitialization_2(resourceInitializationArray, portion) {
        if (::BaseGameInitialization.jclinitstate[0] != 3) ::jclinit(::BaseGameInitialization);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseGameInitialization();
        this.resourceInitializationArray = resourceInitializationArray;
        this.portion = portion;
        return this;
    }
    

    function initKey_1(portion) {
    }
    

    function initKeyMapping_2(abeClientInformation, portion) {
        if (::ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(::InputFeatureFactory.getInstance_0().INPUT_MAPPING)) {
            ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().init_1(abeClientInformation);
            ::ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Game Keys");
            ::ChangedGameFeatureListener.getInstance_0().remove_1(::InputFeatureFactory.getInstance_0().INPUT_MAPPING);
        }
    }
    

    function init_3(abeClientInformation, commandListener, level) {
        local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
        if ((!this.isInitialized_0() && (((level == resourceLoadingLevelFactory.LOAD_ALL.getLevel_0()) || (level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0()))))) {
            local localPortion = 40;
            if ((level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0())) {
                localPortion = 8;
            }
            this.setInitialized_1(true);
            this.initKey_1(this.getPortion_0());
            this.initKeyMapping_2(abeClientInformation, this.getPortion_0());
            ::GameKeyEventFactory.getInstance_0().init_0();
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            progressCanvas.addNormalPortion_2(localPortion, "Game Key Events");
            ::BasicTouchInputFactory.getInstance_0().init_1(::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
            ::CancelTouchButtonInputFactory.getInstance_0();
            progressCanvas.addNormalPortion_2(localPortion, "Touch Input");
            ::CompleteMotionGestureInputToGameMotionGestureInput.getInstance_0().init_0();
            progressCanvas.addNormalPortion_2(localPortion, "Motion Input");
            ::GameFeatureImageCacheFactory.init_0();
            progressCanvas.addNormalPortion_2(localPortion, "Image Cache");
            this.resourceInitializationArray[this.EARLY_RESOURCES].init_0();
        }
    }
    

    function resourceInitialization_1(level) {
        local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
        if ((this.resourceAnimationChange_0() && (level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0()))) {
            this.clearResources_0();
            this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES].init_0();
        }
        if ((this.resourceAnimationChange_0() && (level == resourceLoadingLevelFactory.LOAD_ALL.getLevel_0()))) {
            if (this.allLoaded) {
                this.clearResources_0();
            }
            if ((::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().getList_0().size_0() == 0)) {
                this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES].init_0();
            }
            this.resourceInitializationArray[this.GAME_CHANGABLE_RESOURCES].init_0();
            this.allLoaded = true;
        }
    }
    

    function resourceAnimationChange_0() {
        local changedGameFeatureListener = ::ChangedGameFeatureListener.getInstance_0();
        local gameConfigurationCentral = ::GameConfigurationCentral.getInstance_0();
        if (changedGameFeatureListener.isChangedGameConfiguration_1(gameConfigurationCentral.SCALE)) {
            return true;
        }
        if (::ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(::MainFeatureFactory.getInstance_0().STATIC)) {
            return true;
        }
        return false;
    }
    

    function clearResources_0() {
        this.allLoaded = false;
        ::GameFeatureImageCacheFactory.releaseAll_0();
        local featuredAnimationInterfaceFactoryInterfaceFactory = ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0();
        featuredAnimationInterfaceFactoryInterfaceFactory.clear_0();
        ::FeaturedResourceRelativeRelationshipFactory.getInstance_0().clear_0();
    }
    

    function setGameInitialized_1(gameInitialized) {
        this.gameInitialized = gameInitialized;
    }
    

    function isGameInitialized_0() {
        return this.gameInitialized;
    }
    

    function getPortion_0() {
        return this.portion;
    }
    

    function setInitialized_1(initialized) {
        this.initialized = initialized;
    }
    

    function isInitialized_0() {
        return this.initialized;
    }
}


