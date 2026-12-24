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

::TouchFeatureFactory <- class(::JObject) {
    static jclassname = "TouchFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchFeatureFactory"];
    TOUCH_ENABLED = null;
    SHOW_SCREEN_BUTTONS = null;
    AUTO_HIDE_SHOW_SCREEN_BUTTONS = null;
    HIDE_SCREEN_BUTTONS = null;

    function initFields_TouchFeatureFactory() {
        this.TOUCH_ENABLED = ::TouchFeature().jinit_TouchFeature_1("Touch Enabled");
        this.SHOW_SCREEN_BUTTONS = ::TouchFeature().jinit_TouchFeature_1("Show");
        this.AUTO_HIDE_SHOW_SCREEN_BUTTONS = ::TouchFeature().jinit_TouchFeature_1("Auto Hide (One Level)");
        this.HIDE_SCREEN_BUTTONS = ::TouchFeature().jinit_TouchFeature_1("Hide");
    }
    function staticGet_instance() {
        if (::TouchFeatureFactory.jclinitstate[0] != 3) {
            ::jclinit(::TouchFeatureFactory);
            if (!("TouchFeatureFactory.instance" in ::jstatic)) {
                ::jstatic["TouchFeatureFactory.instance"] <- null;
                ::jstatic["TouchFeatureFactory.instance"] <- ::TouchFeatureFactory().jinit_TouchFeatureFactory_0();
            }
        }
        return ::jstatic["TouchFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchFeatureFactory.jclinitstate[0] != 3) ::jclinit(::TouchFeatureFactory);
        ::jstatic["TouchFeatureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchFeatureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchFeatureFactory.staticGet_instance();
    }
    

    function jinit_TouchFeatureFactory_0() {
        if (::TouchFeatureFactory.jclinitstate[0] != 3) ::jclinit(::TouchFeatureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchFeatureFactory();
        return this;
    }
}


