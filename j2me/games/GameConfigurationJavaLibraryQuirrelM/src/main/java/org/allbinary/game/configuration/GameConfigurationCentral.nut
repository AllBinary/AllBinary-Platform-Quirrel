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

::GameConfigurationCentral <- class(::JObject) {
    static jclassname = "GameConfigurationCentral";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameConfigurationCentral"];
    logUtil = null;
    SCALE = null;
    ORIENTATION = null;
    SENSOR_UPDATE_RATE = null;
    VIBRATION = null;
    CHALLENGE_LEVEL = null;
    COLLIDE_DAMAGE = null;
    DURABILITY_CHALLENGE_LEVEL = null;
    SPEED_CHALLENGE_LEVEL = null;
    ATTACK_CHALLENGE_LEVEL = null;
    CONTROL_LEVEL = null;
    PLAYER_INPUT_WAIT = null;
    SPEED = null;
    SOUND_VOLUME = null;
    MAX_GAME_OBJECTS = null;
    MAX_LAYERS = null;
    gameControlFidelity = 0;

    function initFields_GameConfigurationCentral() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.gameControlFidelity = 36;
    }
    function staticGet_SINGLETON() {
        if (::GameConfigurationCentral.jclinitstate[0] != 3) {
            ::jclinit(::GameConfigurationCentral);
            if (!("GameConfigurationCentral.SINGLETON" in ::jstatic)) {
                ::jstatic["GameConfigurationCentral.SINGLETON"] <- null;
                ::jstatic["GameConfigurationCentral.SINGLETON"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameConfigurationCentral.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GameConfigurationCentral.jclinitstate[0] != 3) ::jclinit(::GameConfigurationCentral);
        ::jstatic["GameConfigurationCentral.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameConfigurationCentral, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        if (::GameConfigurationCentral.jclinitstate[0] != 3) ::jclinit(::GameConfigurationCentral);
        if ((::GameConfigurationCentral.staticGet_SINGLETON() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameConfigurationCentral.staticSet_SINGLETON(::GameConfigurationCentral().jinit_GameConfigurationCentral_0());
        }
        return ::GameConfigurationCentral.staticGet_SINGLETON();
    }
    

    function jinit_GameConfigurationCentral_0() {
        if (::GameConfigurationCentral.jclinitstate[0] != 3) ::jclinit(::GameConfigurationCentral);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameConfigurationCentral();
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.SCALE = ::GameConfiguration().jinit_GameConfiguration_4("Scale", smallIntegerSingletonFactory.getAt_1(2), smallIntegerSingletonFactory.getAt_1(2), smallIntegerSingletonFactory.getAt_1(3));
        this.ORIENTATION = ::GameConfiguration().jinit_GameConfiguration_4("Orientation", smallIntegerSingletonFactory.getAt_1(0), smallIntegerSingletonFactory.getAt_1(0), smallIntegerSingletonFactory.getAt_1(8));
        this.SENSOR_UPDATE_RATE = ::GameConfiguration().jinit_GameConfiguration_4("Sensor Update Rate", smallIntegerSingletonFactory.getAt_1(0), smallIntegerSingletonFactory.getAt_1(0), smallIntegerSingletonFactory.getAt_1(3));
        this.VIBRATION = ::GameConfiguration().jinit_GameConfiguration_4("Vibration", smallIntegerSingletonFactory.getAt_1(0), smallIntegerSingletonFactory.getAt_1(0), smallIntegerSingletonFactory.getAt_1(3));
        this.CHALLENGE_LEVEL = ::GameConfiguration().jinit_GameConfiguration_4("Global Challenge Level", smallIntegerSingletonFactory.getAt_1(3), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.COLLIDE_DAMAGE = ::GameConfiguration().jinit_GameConfiguration_4("Collide Damage Challenge Level", smallIntegerSingletonFactory.getAt_1(3), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.DURABILITY_CHALLENGE_LEVEL = ::GameConfiguration().jinit_GameConfiguration_4("Enemy Durability Challenge Level", smallIntegerSingletonFactory.getAt_1(3), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.SPEED_CHALLENGE_LEVEL = ::GameConfiguration().jinit_GameConfiguration_4("Enemy Speed Challenge Level", smallIntegerSingletonFactory.getAt_1(3), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.ATTACK_CHALLENGE_LEVEL = ::GameConfiguration().jinit_GameConfiguration_4("Enemy Attack Challenge Level", smallIntegerSingletonFactory.getAt_1(3), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.CONTROL_LEVEL = ::GameConfiguration().jinit_GameConfiguration_4("Control Fidelity", smallIntegerSingletonFactory.getAt_1(5), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.PLAYER_INPUT_WAIT = ::GameConfiguration().jinit_GameConfiguration_4("Input Wait", smallIntegerSingletonFactory.getAt_1(5), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.SPEED = ::GameConfiguration().jinit_GameConfiguration_4("Game Speed (Device Specific)", smallIntegerSingletonFactory.getAt_1(5), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(10));
        this.SOUND_VOLUME = ::GameConfiguration().jinit_GameConfiguration_4("Sound Volume", smallIntegerSingletonFactory.getAt_1(6), smallIntegerSingletonFactory.getAt_1(0), smallIntegerSingletonFactory.getAt_1(10));
        this.MAX_GAME_OBJECTS = ::GameConfiguration().jinit_GameConfiguration_4("Max Game Objects", smallIntegerSingletonFactory.getAt_1(20), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(50));
        this.MAX_LAYERS = ::GameConfiguration().jinit_GameConfiguration_4("Max Layers", smallIntegerSingletonFactory.getAt_1(20), smallIntegerSingletonFactory.getAt_1(1), smallIntegerSingletonFactory.getAt_1(50));
        return this;
    }
    

    function load_1(abeClientInformation) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
            local keyValuePersistance = ::GameConfigurationPersistanceSingleton.getInstance_0();
            keyValuePersistance.clear_0();
            keyValuePersistance.loadAll_1(abeClientInformation);
            local list = keyValuePersistance.getIds_0();
            if ((list.size_0() > 0)) {
                local hashtable = keyValuePersistance.get_1(0);
                local anyType = ::jcall(this.SCALE, "getName_0");
                local value = hashtable.get_1(anyType);
                this.SCALE.setValue_1(smallIntegerSingletonFactory.getAt_1(::jcall(::Integer.valueOf_1(value), "intValue_0")));
            } else {
                this.logUtil.putF_3("No Game Configuration To Load", this, commonStrings.LOAD);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.LOAD, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setGameControlFidelity_1(gameControlFidelity) {
        this.gameControlFidelity = gameControlFidelity;
    }
    

    function getGameControlFidelity_0() {
        return this.gameControlFidelity;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonStrings = ::CommonSeps.getInstance_0();
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.SCALE, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.SCALE.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.ORIENTATION, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.ORIENTATION.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.SENSOR_UPDATE_RATE, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.SENSOR_UPDATE_RATE.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.VIBRATION, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.VIBRATION.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.CHALLENGE_LEVEL, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.CHALLENGE_LEVEL.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.COLLIDE_DAMAGE, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.COLLIDE_DAMAGE.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.DURABILITY_CHALLENGE_LEVEL, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.DURABILITY_CHALLENGE_LEVEL.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.SPEED_CHALLENGE_LEVEL, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.SPEED_CHALLENGE_LEVEL.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.ATTACK_CHALLENGE_LEVEL, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.ATTACK_CHALLENGE_LEVEL.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.CONTROL_LEVEL, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.CONTROL_LEVEL.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.SPEED, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.SPEED.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.MAX_GAME_OBJECTS, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.MAX_GAME_OBJECTS.getValue_0(), "intValue_0"));
        stringBuffer.append_1(commonStrings.COMMA_SEP);
        stringBuffer.append_1(::jcall(this.MAX_LAYERS, "getName_0"));
        stringBuffer.append_1(commonStrings.EQUALS);
        stringBuffer.appendint_1(::jcall(this.MAX_LAYERS.getValue_0(), "intValue_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
}


