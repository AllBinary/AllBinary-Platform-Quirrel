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

::MainFeatureFactory <- class(::JObject) {
    static jclassname = "MainFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    FULL_SCREEN = null;
    TITLE_BAR = null;
    STATIC = null;
    LOAD_ONDEMAND = null;
    LOAD_ALL = null;

    function initFields_MainFeatureFactory() {
        this.FULL_SCREEN = ::Feature().jinit_Feature_1("Full Screen");
        this.TITLE_BAR = ::Feature().jinit_Feature_1("Title Bar");
        this.STATIC = ::Feature().jinit_Feature_1("Static Dependent Feature");
        this.LOAD_ONDEMAND = ::Feature().jinit_Feature_1("Load OnDemand");
        this.LOAD_ALL = ::Feature().jinit_Feature_1("Load All");
    }

    function jinit_MainFeatureFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MainFeatureFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("MainFeatureFactory.instance" in ::jstatic)) {
            ::jstatic["MainFeatureFactory.instance"] <- null;
            ::jstatic["MainFeatureFactory.instance"] <- ::MainFeatureFactory().jinit_MainFeatureFactory_0();
        }
        return ::jstatic["MainFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["MainFeatureFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::MainFeatureFactory.staticGet_instance();
    }
}


