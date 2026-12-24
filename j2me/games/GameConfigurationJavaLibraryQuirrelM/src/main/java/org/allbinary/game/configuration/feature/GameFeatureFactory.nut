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
// package org.allbinary.game.configuration.feature

::GameFeatureFactory <- class(::JObject) {
    static jclassname = "GameFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameFeatureFactory"];
    SOUND = null;
    MUSIC = null;
    SCREEN_SHAKE = null;
    POST_IMAGE_LOADING_MODIFICATION = null;
    HEALTH_BARS = null;
    DAMAGE_FLOATERS = null;
    GAME_INPUT_LAYER_PROCESSOR = null;
    ARTIFICIAL_INTELLEGENCE_PROCESSOR = null;
    COLLIDABLE_INTERFACE_LAYER_PROCESSOR = null;
    TICKABLE_LAYER_PROCESSOR = null;
    CHEATING = null;
    DROPPED_ITEMS = null;
    DROPPED_ITEMS_FROM_DEATH = null;
    TEST_DESTROYED_LAYER_PROCESSOR = null;
    COLLISIONS_WITH_SOURCE = null;
    COLLISIONS_FORCED_TWO_DIMENSIONAL = null;

    function initFields_GameFeatureFactory() {
        this.SOUND = ::GameFeature().jinit_GameFeature_1("Sound");
        this.MUSIC = ::GameFeature().jinit_GameFeature_1("Music");
        this.SCREEN_SHAKE = ::Feature().jinit_Feature_1("Screen Shake");
        this.POST_IMAGE_LOADING_MODIFICATION = ::Feature().jinit_Feature_1("Post Image Loading Modification (Scaling, Rotation, or Other)");
        this.HEALTH_BARS = ::GameFeature().jinit_GameFeature_1("Health Bars");
        this.DAMAGE_FLOATERS = ::GameFeature().jinit_GameFeature_1("Damage Floaters");
        this.GAME_INPUT_LAYER_PROCESSOR = ::GameFeature().jinit_GameFeature_1("Game Input Layer Processor");
        this.ARTIFICIAL_INTELLEGENCE_PROCESSOR = ::GameFeature().jinit_GameFeature_1("Artificial Intelligence Layer Processor");
        this.COLLIDABLE_INTERFACE_LAYER_PROCESSOR = ::GameFeature().jinit_GameFeature_1("Collidable Interface Layer Processor");
        this.TICKABLE_LAYER_PROCESSOR = ::GameFeature().jinit_GameFeature_1("Tickable Layer Processor");
        this.CHEATING = ::GameFeature().jinit_GameFeature_1("Cheating");
        this.DROPPED_ITEMS = ::GameFeature().jinit_GameFeature_1("Drops");
        this.DROPPED_ITEMS_FROM_DEATH = ::GameFeature().jinit_GameFeature_1("Drops from Dead");
        this.TEST_DESTROYED_LAYER_PROCESSOR = ::GameFeature().jinit_GameFeature_1("Destroyed Layer Processor");
        this.COLLISIONS_WITH_SOURCE = ::GameFeature().jinit_GameFeature_1("Allow Collisions With Source");
        this.COLLISIONS_FORCED_TWO_DIMENSIONAL = ::GameFeature().jinit_GameFeature_1("Collisions Forced Two Dimensional");
    }
    function staticGet_instance() {
        if (::GameFeatureFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameFeatureFactory);
            if (!("GameFeatureFactory.instance" in ::jstatic)) {
                ::jstatic["GameFeatureFactory.instance"] <- null;
                ::jstatic["GameFeatureFactory.instance"] <- ::GameFeatureFactory().jinit_GameFeatureFactory_0();
            }
        }
        return ::jstatic["GameFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameFeatureFactory.jclinitstate[0] != 3) ::jclinit(::GameFeatureFactory);
        ::jstatic["GameFeatureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameFeatureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameFeatureFactory.staticGet_instance();
    }
    

    function jinit_GameFeatureFactory_0() {
        if (::GameFeatureFactory.jclinitstate[0] != 3) ::jclinit(::GameFeatureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameFeatureFactory();
        return this;
    }
}


