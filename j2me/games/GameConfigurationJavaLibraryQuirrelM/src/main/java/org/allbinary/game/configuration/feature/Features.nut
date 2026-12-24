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

::Features <- class(::JObject) {
    static jclassname = "Features";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "Features"];
    logUtil = null;
    commonStrings = null;
    list = null;
    defaultList = null;

    function initFields_Features() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    function staticGet_SINGLETON() {
        if (::Features.jclinitstate[0] != 3) {
            ::jclinit(::Features);
            if (!("Features.SINGLETON" in ::jstatic)) {
                ::jstatic["Features.SINGLETON"] <- null;
                ::jstatic["Features.SINGLETON"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["Features.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::Features.jclinitstate[0] != 3) ::jclinit(::Features);
        ::jstatic["Features.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Features, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        if (::Features.jclinitstate[0] != 3) ::jclinit(::Features);
        if ((::Features.staticGet_SINGLETON() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::Features.staticSet_SINGLETON(::Features().jinit_Features_0());
        }
        return ::Features.staticGet_SINGLETON();
    }
    

    function jinit_Features_0() {
        if (::Features.jclinitstate[0] != 3) ::jclinit(::Features);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Features();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.defaultList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.init_0();
        return this;
    }
    

    function addDefault_1(gameFeature) {
        this.add_1(gameFeature);
        if (!::jcall(this.defaultList, "contains_1", gameFeature)) {
            this.defaultList.add_1(gameFeature);
        }
    }
    

    function add_1(gameFeature) {
        if (!::jcall(this.list, "contains_1", gameFeature)) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(::jcall(gameFeature, "toString_0")), "toString_0"), this, this.commonStrings.ADD);
            this.list.add_1(gameFeature);
            ::GameFeatureEventHandler.getInstance_0().fireEvent_1(::GameFeatureEvent().jinit_GameFeatureEvent_2(gameFeature, ::jcall(gameFeature, "toString_0")));
        }
    }
    

    function removeDefault_1(gameFeature) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(::jcall(gameFeature, "toString_0")), "toString_0"), this, "removeDefault");
        this.remove_1(gameFeature);
        this.defaultList.remove_1(gameFeature);
    }
    

    function remove_1(gameFeature) {
        if (::jcall(this.list, "contains_1", gameFeature)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.REMOVE);
            this.list.remove_1(gameFeature);
            ::GameFeatureEventHandler.getInstance_0().fireEvent_1(::GameFeatureEvent().jinit_GameFeatureEvent_2(gameFeature, ::jcall(gameFeature, "toString_0")));
        }
    }
    

    function init_0() {
        try {
            local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
            local inputFeatureFactory = ::InputFeatureFactory.getInstance_0();
            local sensorFeatureFactory = ::SensorFeatureFactory.getInstance_0();
            local touchFeatureFactory = ::TouchFeatureFactory.getInstance_0();
            this.addDefault_1(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR);
            this.addDefault_1(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
            this.addDefault_1(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR);
            this.addDefault_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR);
            this.addDefault_1(inputFeatureFactory.MULTI_KEY_PRESS);
            this.addDefault_1(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES);
            this.addDefault_1(gameFeatureFactory.SCREEN_SHAKE);
            this.addDefault_1(gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION);
            local operatingSystemInterface = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
            if (operatingSystemInterface.isOverScan_0()) {
                this.addDefault_1(sensorFeatureFactory.NO_ORIENTATION);
                this.addDefault_1(touchFeatureFactory.HIDE_SCREEN_BUTTONS);
            } else {
                this.addDefault_1(sensorFeatureFactory.ORIENTATION_SENSORS);
                this.addDefault_1(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            }
            this.addDefault_1(touchFeatureFactory.TOUCH_ENABLED);
            this.addDefault_1(::MainFeatureFactory.getInstance_0().FULL_SCREEN);
            this.addDefault_1(::MainFeatureFactory.getInstance_0().LOAD_ONDEMAND);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function isDefault_1(gameFeature) {
        return ::jcall(this.defaultList, "contains_1", gameFeature);
    }
    

    function isFeature_1(gameFeature) {
        return ::jcall(this.list, "contains_1", gameFeature);
    }
    

    function toggle_1(gameFeature) {
        if (this.isFeature_1(gameFeature)) {
            this.remove_1(gameFeature);
        } else {
            this.add_1(gameFeature);
        }
    }
}


