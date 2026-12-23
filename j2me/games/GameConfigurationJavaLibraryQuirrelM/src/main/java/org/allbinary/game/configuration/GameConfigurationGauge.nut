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

::GameConfigurationGauge <- class(::Gauge) {
    static jclassname = "GameConfigurationGauge";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";

    function initFields_GameConfigurationGauge() {
    }
    

    function jinit_GameConfigurationGauge_1(gameConfiguration) {
        ::Gauge.jinit_Gauge_4.call(this, ::jcall(gameConfiguration, "getName_0"), ::jcall(gameConfiguration.isModifiable_0(), "booleanValue_0"), ::jint(::jcall(gameConfiguration.getMaxValue_0(), "intValue_0") - ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")), ::jint(::jcall(gameConfiguration.getValue_0(), "intValue_0") - ::jcall(gameConfiguration.getMinValue_0(), "intValue_0")));
        this.initFields_GameConfigurationGauge();
        return this;
    }
}


