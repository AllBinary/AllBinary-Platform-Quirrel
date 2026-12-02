/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer

::SensorActionFactory <- class(::JObject) {
    static jclassname = "SensorActionFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    ATTACK = null;
    EVADE = null;

    function initFields_SensorActionFactory() {
        this.ATTACK = ::SensorAction().jinit_SensorAction_1("Attack");
        this.EVADE = ::SensorAction().jinit_SensorAction_1("Evade");
    }
    function staticGet_instance() {
        if (!("SensorActionFactory.instance" in ::jstatic)) {
            ::jstatic["SensorActionFactory.instance"] <- null;
            ::jstatic["SensorActionFactory.instance"] <- ::SensorActionFactory().jinit_SensorActionFactory_0();
        }
        return ::jstatic["SensorActionFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["SensorActionFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::SensorActionFactory.staticGet_instance();
    }
    

    function jinit_SensorActionFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SensorActionFactory();
        return this;
    }
}


