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

::GameFeatureItemStateListener <- class(::JObject) {
    static jclassname = "GameFeatureItemStateListener";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ItemStateListener ";
    static jclinitstate = [0, "GameFeatureItemStateListener"];
    logUtil = null;
    gameOptionsForm = null;

    function initFields_GameFeatureItemStateListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    function staticGet_toggleList() {
        if (::GameFeatureItemStateListener.jclinitstate[0] != 3) {
            ::jclinit(::GameFeatureItemStateListener);
            if (!("GameFeatureItemStateListener.toggleList" in ::jstatic)) {
                ::jstatic["GameFeatureItemStateListener.toggleList"] <- null;
                ::jstatic["GameFeatureItemStateListener.toggleList"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["GameFeatureItemStateListener.toggleList"];
    }
    function staticSet_toggleList(value) {
        if (::GameFeatureItemStateListener.jclinitstate[0] != 3) ::jclinit(::GameFeatureItemStateListener);
        ::jstatic["GameFeatureItemStateListener.toggleList"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameFeatureItemStateListener, ["toggleList"]);
    }
    

    function jinit_GameFeatureItemStateListener_1(gameOptionsForm) {
        if (::GameFeatureItemStateListener.jclinitstate[0] != 3) ::jclinit(::GameFeatureItemStateListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameFeatureItemStateListener();
        this.gameOptionsForm = gameOptionsForm;
        local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR);
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.DAMAGE_FLOATERS);
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.DROPPED_ITEMS);
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR);
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.HEALTH_BARS);
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.SOUND);
        ::GameFeatureItemStateListener.add_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR);
        return this;
    }
    

    function add_1(gameFeature) {
        if (::GameFeatureItemStateListener.jclinitstate[0] != 3) ::jclinit(::GameFeatureItemStateListener);
        if (!::jcall(::GameFeatureItemStateListener.staticGet_toggleList(), "contains_1", gameFeature)) {
            ::GameFeatureItemStateListener.staticGet_toggleList().add_1(gameFeature);
        }
    }
    

    function itemStateChanged_1(item) {
        try {
            local itemLabel = item.getLabel_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().ITEM_LABEL).append_1(itemLabel), "toString_0"), this, "itemStateChanged");
            if (::jinstanceof(item, "GameConfigurationGauge")) {
                ::GameConfigurationUtil.getInstance_0().change_2(this.gameOptionsForm, item);
            } else if (::jinstanceof(item, "ChoiceGroup")) {
                local gameFeatureUtil = ::GameFeatureUtil.getInstance_0();
                if (gameFeatureUtil.isExclusive_1(itemLabel)) {
                    gameFeatureUtil.updateExclusiveForChoiceGroup_1(item);
                } else {
                    gameFeatureUtil.updateMultiple_1(item);
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "itemStateChanged", e);
            } else {
                throw jcaught0;
            }
        }
    }
}


