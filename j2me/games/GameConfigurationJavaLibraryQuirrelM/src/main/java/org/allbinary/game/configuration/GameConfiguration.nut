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
// package org.allbinary.game.configuration

::GameConfiguration <- class(::JObject) {
    static jclassname = "GameConfiguration";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameConfiguration"];
    name = null;
    defaultValue = null;
    value = null;
    minValue = null;
    maxValue = null;
    modifiable = null;

    function initFields_GameConfiguration() {
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.defaultValue = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
        this.value = ::GameConfiguration.staticGet_MIN_VALUE();
        this.minValue = this.defaultValue;
        this.maxValue = this.defaultValue;
        this.modifiable = ::BooleanFactory.getInstance_0().TRUE;
    }
    function staticGet_MIN_VALUE() {
        if (::GameConfiguration.jclinitstate[0] != 3) {
            ::jclinit(::GameConfiguration);
            if (!("GameConfiguration.MIN_VALUE" in ::jstatic)) {
                ::jstatic["GameConfiguration.MIN_VALUE"] <- null;
                ::jstatic["GameConfiguration.MIN_VALUE"] <- ::Integer.staticGet_MIN_VALUE();
            }
        }
        return ::jstatic["GameConfiguration.MIN_VALUE"];
    }
    function staticSet_MIN_VALUE(value) {
        if (::GameConfiguration.jclinitstate[0] != 3) ::jclinit(::GameConfiguration);
        ::jstatic["GameConfiguration.MIN_VALUE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameConfiguration, ["MIN_VALUE"]);
    }
    

    function jinit_GameConfiguration_4(name, defaultValue, minValue, maxValue) {
        if (::GameConfiguration.jclinitstate[0] != 3) ::jclinit(::GameConfiguration);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameConfiguration();
        this.setName_1(name);
        this.setDefaultValue_1(defaultValue);
        this.value = this.getDefaultValue_0();
        this.setMinValue_1(minValue);
        this.setMaxValue_1(maxValue);
        ::GameConfigurationSingleton.getInstance_0().getHashtable_0().put_2(this.getName_0(), this);
        return this;
    }
    

    function setValue_1(value) {
        if ((this.value != value)) {
            local oldValue = this.value;
            this.value = value;
            ::GameFeatureEventHandler.getInstance_0().fireEvent_1(::GameFeatureEvent().jinit_GameFeatureEvent_2(this, ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.name).append_1(" value: from: ").appendint_1(::jcall(oldValue, "intValue_0")).append_1(" to ").appendint_1(::jcall(this.value, "intValue_0")), "toString_0")));
        }
    }
    

    function getValue_0() {
        return this.value;
    }
    

    function setMaxValue_1(maxValue) {
        this.maxValue = maxValue;
    }
    

    function getMaxValue_0() {
        return this.maxValue;
    }
    

    function setMinValue_1(minValue) {
        this.minValue = minValue;
    }
    

    function getMinValue_0() {
        return this.minValue;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setDefaultValue_1(defaultValue) {
        this.defaultValue = defaultValue;
    }
    

    function getDefaultValue_0() {
        return this.defaultValue;
    }
    

    function setDefault_0() {
        this.setValue_1(this.getDefaultValue_0());
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Name: ");
        stringBuffer.append_1(this.name);
        stringBuffer.append_1(" Min: ");
        stringBuffer.appendint_1(::jcall(this.getMinValue_0(), "intValue_0"));
        stringBuffer.append_1(" Max: ");
        stringBuffer.appendint_1(::jcall(this.getMaxValue_0(), "intValue_0"));
        stringBuffer.append_1(" Value: ");
        stringBuffer.appendint_1(::jcall(this.getValue_0(), "intValue_0"));
        stringBuffer.append_1(" Default: ");
        stringBuffer.appendint_1(::jcall(this.getDefaultValue_0(), "intValue_0"));
        stringBuffer.append_1(" Modifiable: ");
        stringBuffer.appendboolean_1(::jcall(this.isModifiable_0(), "booleanValue_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function setModifiable_1(modifiable) {
        this.modifiable = modifiable;
    }
    

    function isModifiable_0() {
        return this.modifiable;
    }
}


