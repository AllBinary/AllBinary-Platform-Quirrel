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
// package org.allbinary.game.configuration.event

::BaseChangedGameFeatureListener <- class(::JObject) {
    static jclassname = "BaseChangedGameFeatureListener";
    static jpackage = "org.allbinary.game.configuration.event";
    static jinterfaces = " GameFeatureListenerInterface ";
    logUtil = null;
    gameFeatureUtil = null;
    list = null;
    changed = false;

    function initFields_BaseChangedGameFeatureListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.gameFeatureUtil = ::GameFeatureUtil.getInstance_0();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.changed = true;
    }

    function jinit_BaseChangedGameFeatureListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseChangedGameFeatureListener();
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::CommonStrings.getInstance_0().NOT_IMPLEMENTED, this);
    }
    

    function onGameFeatureChange_1(gameFeatureEvent) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameFeatureUtil.GAME_FEATURE_CHANGED).append_1(gameFeatureEvent.getWhatChanged_0()), "toString_0"), this, this.gameFeatureUtil.ON_GAME_FEATURE_CHANGE);
        this.list.add_1(gameFeatureEvent.getGameOption_0());
        this.setChanged_1(true);
    }
    

    function add_1(gameFeature) {
        this.list.add_1(gameFeature);
    }
    

    function remove_1(gameFeature) {
        this.list.remove_1(gameFeature);
    }
    

    function setChanged_1(initialized) {
        this.changed = initialized;
        if (!this.isChanged_0()) {
            this.list.clear_0();
        }
    }
    

    function isChangedFeature_1(gameFeature) {
        local isChanged = ::jcall(this.list, "contains_1", gameFeature);
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("GameFeature: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", gameFeature));
        stringBuffer.append_1(" isFeature: ");
        stringBuffer.appendboolean_1(::Features.getInstance_0().isFeature_1(gameFeature));
        stringBuffer.append_1(" isChanged: ");
        stringBuffer.appendboolean_1(isChanged);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "isChanged");
        return isChanged;
    }
    

    function isChanged_0() {
        return this.changed;
    }
}


