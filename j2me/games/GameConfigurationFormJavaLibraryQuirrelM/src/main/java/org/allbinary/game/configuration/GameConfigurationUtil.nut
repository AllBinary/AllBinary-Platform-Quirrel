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

::GameConfigurationUtil <- class(::JObject) {
    static jclassname = "GameConfigurationUtil";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameConfigurationUtil"];
    logUtil = null;
    commonStrings = null;
    GAUGE_UPDATE = null;
    FROM = null;
    TO = null;
    COMPETITION_VALUE = 0;

    function initFields_GameConfigurationUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.GAUGE_UPDATE = "Gauge Update: ";
        this.FROM = " from: ";
        this.TO = " to: ";
        this.COMPETITION_VALUE = 1;
    }

    function jinit_GameConfigurationUtil_0() {
        if (::GameConfigurationUtil.jclinitstate[0] != 3) ::jclinit(::GameConfigurationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameConfigurationUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GameConfigurationUtil.jclinitstate[0] != 3) {
            ::jclinit(::GameConfigurationUtil);
            if (!("GameConfigurationUtil.instance" in ::jstatic)) {
                ::jstatic["GameConfigurationUtil.instance"] <- null;
                ::jstatic["GameConfigurationUtil.instance"] <- ::GameConfigurationUtil().jinit_GameConfigurationUtil_0();
            }
        }
        return ::jstatic["GameConfigurationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GameConfigurationUtil.jclinitstate[0] != 3) ::jclinit(::GameConfigurationUtil);
        ::jstatic["GameConfigurationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameConfigurationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameConfigurationUtil.staticGet_instance();
    }
    

    function change_2(gameOptionsForm, gauge) {
        this.update_1(gauge);
        local gameConfigurationSingleton = ::GameConfigurationSingleton.getInstance_0();
        local gameConfiguration = gameConfigurationSingleton.getInstanceByName_1(gauge.getLabel_0());
        this.updateChallange_2(gameOptionsForm, gameConfiguration);
    }
    

    function update_1(gauge) {
        local gameConfigurationSingleton = ::GameConfigurationSingleton.getInstance_0();
        local gameConfiguration = gameConfigurationSingleton.getInstanceByName_1(gauge.getLabel_0());
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local value = smallIntegerSingletonFactory.getAt_1((gauge.getValue_0() + ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")));
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.GAUGE_UPDATE);
        stringBuffer.append_1(::jcall(gameConfiguration, "getName_0"));
        stringBuffer.append_1(this.FROM);
        stringBuffer.appendint_1(::jcall(gameConfiguration.getValue_0(), "intValue_0"));
        stringBuffer.append_1(this.TO);
        stringBuffer.appendint_1(::jcall(value, "intValue_0"));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.UPDATE);
        gameConfiguration.setValue_1(value);
    }
    

    function setDefault_1(gauge) {
        local gameConfigurationSingleton = ::GameConfigurationSingleton.getInstance_0();
        local gameConfiguration = gameConfigurationSingleton.getInstanceByName_1(gauge.getLabel_0());
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Gauge Default: ");
        stringBuffer.append_1(::jcall(gameConfiguration, "getName_0"));
        stringBuffer.append_1(this.TO);
        stringBuffer.appendint_1(::jcall(gameConfiguration.getDefaultValue_0(), "intValue_0"));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "setDefault");
        gauge.setValue_1(::jint(::jcall(gameConfiguration.getDefaultValue_0(), "intValue_0") - ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")));
        gameConfiguration.setValue_1(gameConfiguration.getDefaultValue_0());
    }
    

    function updateChallange_2(gameOptionsForm, gameConfiguration) {
        local gameConfigurationSingleton = ::GameConfigurationSingleton.getInstance_0();
        local gameConfigurationCentral = ::GameConfigurationCentral.getInstance_0();
        if ((gameConfiguration == gameConfigurationCentral.CHALLENGE_LEVEL)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "updateChallange");
            gameConfigurationCentral.COLLIDE_DAMAGE.setValue_1(gameConfiguration.getValue_0());
            gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.setValue_1(gameConfiguration.getValue_0());
            gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.setValue_1(gameConfiguration.getValue_0());
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setValue_1(gameConfiguration.getValue_0());
            local size = gameOptionsForm.size_0();
            for (local index = 0; (index < size); index++) {
                local item = gameOptionsForm.get_1(index);
                if (::jinstanceof(item, "GameConfigurationGauge")) {
                    local gauge = item;
                    local name = item.getLabel_0();
                    local nextGameConfiguration = gameConfigurationSingleton.getInstanceByName_1(name);
                    if ((nextGameConfiguration == gameConfigurationCentral.COLLIDE_DAMAGE)) {
                        gauge.setValue_1(::jint(::jcall(gameConfigurationCentral.COLLIDE_DAMAGE.getValue_0(), "intValue_0") - ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")));
                    } else if ((nextGameConfiguration == gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL)) {
                        gauge.setValue_1(::jint(::jcall(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue_0(), "intValue_0") - ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")));
                    } else if ((nextGameConfiguration == gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL)) {
                        gauge.setValue_1(::jint(::jcall(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue_0(), "intValue_0") - ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")));
                    } else if ((nextGameConfiguration == gameConfigurationCentral.SPEED_CHALLENGE_LEVEL)) {
                        gauge.setValue_1(::jint(::jcall(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue_0(), "intValue_0") - ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")));
                    }
                }
            }
        }
    }
    

    function updateCompetitionValue_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "updateCompetitionValue");
        local gameConfigurationCentral = ::GameConfigurationCentral.getInstance_0();
        this.COMPETITION_VALUE = ::jint(::jint(::jint(::jcall(gameConfigurationCentral.COLLIDE_DAMAGE.getValue_0(), "intValue_0") + ::jcall(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue_0(), "intValue_0")) + ::jcall(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue_0(), "intValue_0")) + ::jcall(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue_0(), "intValue_0"));
        this.COMPETITION_VALUE = ((this.COMPETITION_VALUE >> (2 & 31)));
    }
    

    function getCompetitionValue_0() {
        return this.COMPETITION_VALUE;
    }
}


