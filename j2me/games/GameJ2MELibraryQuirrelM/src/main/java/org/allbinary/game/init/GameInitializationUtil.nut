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

::GameInitializationUtil <- class(::JObject) {
    static jclassname = "GameInitializationUtil";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInitializationUtil"];
    EVENT = null;

    function initFields_GameInitializationUtil() {
        this.EVENT = ::GameInitializedEvent().jinit_GameInitializedEvent_1(this);
    }

    function jinit_GameInitializationUtil_0() {
        if (::GameInitializationUtil.jclinitstate[0] != 3) ::jclinit(::GameInitializationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInitializationUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GameInitializationUtil.jclinitstate[0] != 3) {
            ::jclinit(::GameInitializationUtil);
            if (!("GameInitializationUtil.instance" in ::jstatic)) {
                ::jstatic["GameInitializationUtil.instance"] <- null;
                ::jstatic["GameInitializationUtil.instance"] <- ::GameInitializationUtil().jinit_GameInitializationUtil_0();
            }
        }
        return ::jstatic["GameInitializationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInitializationUtil.jclinitstate[0] != 3) ::jclinit(::GameInitializationUtil);
        ::jstatic["GameInitializationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInitializationUtil, ["instance"]);
    }
    

    function initDemo_3(abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface) {
        local mainFeatureFactory = ::MainFeatureFactory.getInstance_0();
        if (::ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(mainFeatureFactory.STATIC)) {
            local gameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance_0();
            local features = ::Features.getInstance_0();
            if (features.isFeature_1(mainFeatureFactory.LOAD_ALL)) {
                this.initGame_3(abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface);
            } else if (features.isFeature_1(mainFeatureFactory.LOAD_ONDEMAND)) {
                local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
                gameInitializationInterface.init_3(abeClientInformation, canvas.getCustomCommandListener_0(), resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0());
                this.EVENT.setResourceLoadingLevel_1(resourceLoadingLevelFactory.LOAD_EARLY);
            } else {
                throw ::Exception().jinit_Exception_1("No Loading Feature Available");
            }
            ::GameInitializedEventHandler.getInstance_0().fireEvent_1(this.EVENT);
        }
    }
    

    function initGame_3(abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface) {
        if (::ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(::MainFeatureFactory.getInstance_0().STATIC)) {
            local gameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance_0();
            local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
            gameInitializationInterface.init_3(abeClientInformation, canvas.getCustomCommandListener_0(), resourceLoadingLevelFactory.LOAD_ALL.getLevel_0());
            this.EVENT.setResourceLoadingLevel_1(resourceLoadingLevelFactory.LOAD_ALL);
            ::GameInitializedEventHandler.getInstance_0().fireEvent_1(this.EVENT);
            ::ChangedGameFeatureListener.getInstance_0().remove_1(::MainFeatureFactory.getInstance_0().STATIC);
        }
    }
    

    function getInstance_0() {
        return ::GameInitializationUtil.staticGet_instance();
    }
}


