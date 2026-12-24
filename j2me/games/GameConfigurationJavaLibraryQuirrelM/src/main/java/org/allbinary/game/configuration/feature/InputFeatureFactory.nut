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

::InputFeatureFactory <- class(::JObject) {
    static jclassname = "InputFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputFeatureFactory"];
    REMOVE_DUPLICATE_KEY_PRESSES = null;
    INPUT_MAPPING = null;
    MULTI_KEY_PRESS = null;
    SINGLE_KEY_REPEAT_PRESS = null;
    SINGLE_KEY_PRESS = null;

    function initFields_InputFeatureFactory() {
        this.REMOVE_DUPLICATE_KEY_PRESSES = ::InputFeature().jinit_InputFeature_1("Remove Duplicate Key Presses");
        this.INPUT_MAPPING = ::InputFeature().jinit_InputFeature_1("Input Mapping");
        this.MULTI_KEY_PRESS = ::InputFeature().jinit_InputFeature_1("Multi Key Press");
        this.SINGLE_KEY_REPEAT_PRESS = ::InputFeature().jinit_InputFeature_1("Single Key Repeat Press");
        this.SINGLE_KEY_PRESS = ::InputFeature().jinit_InputFeature_1("Single Key Press");
    }
    function staticGet_instance() {
        if (::InputFeatureFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputFeatureFactory);
            if (!("InputFeatureFactory.instance" in ::jstatic)) {
                ::jstatic["InputFeatureFactory.instance"] <- null;
                ::jstatic["InputFeatureFactory.instance"] <- ::InputFeatureFactory().jinit_InputFeatureFactory_0();
            }
        }
        return ::jstatic["InputFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InputFeatureFactory.jclinitstate[0] != 3) ::jclinit(::InputFeatureFactory);
        ::jstatic["InputFeatureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputFeatureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InputFeatureFactory.staticGet_instance();
    }
    

    function jinit_InputFeatureFactory_0() {
        if (::InputFeatureFactory.jclinitstate[0] != 3) ::jclinit(::InputFeatureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputFeatureFactory();
        return this;
    }
    

    function isSingleKeyProcessing_0() {
        local features = ::Features.getInstance_0();
        if ((features.isFeature_1(this.SINGLE_KEY_REPEAT_PRESS) || features.isFeature_1(this.SINGLE_KEY_PRESS))) {
            return true;
        } else {
            return false;
        }
    }
}


