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
// package org.allbinary.game.physics.friction

::FrictionData <- class(::JObject) {
    static jclassname = "FrictionData";
    static jpackage = "org.allbinary.game.physics.friction";
    static jinterfaces = " ";

    function initFields_FrictionData() {
    }
    function staticGet_FRICTION_DENOMINATOR() {
        if (!("FrictionData.FRICTION_DENOMINATOR" in ::jstatic)) {
            ::jstatic["FrictionData.FRICTION_DENOMINATOR"] <- 0;
            ::jstatic["FrictionData.FRICTION_DENOMINATOR"] <- 100;
        }
        return ::jstatic["FrictionData.FRICTION_DENOMINATOR"];
    }
    function staticSet_FRICTION_DENOMINATOR(value) {
        ::jstatic["FrictionData.FRICTION_DENOMINATOR"] <- value;
        return value;
    };
    

    function jinit_FrictionData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FrictionData();
        return this;
    }
    

    function getFrictionDenominator_0() {
        return ::FrictionData.staticGet_FRICTION_DENOMINATOR();
    }
}


