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
// package org.allbinary.game.layer.special

::AnalogInputBuilder <- class(::JObject) {
    static jclassname = "AnalogInputBuilder";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";

    function initFields_AnalogInputBuilder() {
    }

    function jinit_AnalogInputBuilder_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnalogInputBuilder();
        return this;
    }
    function staticGet_instance() {
        if (!("AnalogInputBuilder.instance" in ::jstatic)) {
            ::jstatic["AnalogInputBuilder.instance"] <- null;
            ::jstatic["AnalogInputBuilder.instance"] <- ::AnalogInputBuilder().jinit_AnalogInputBuilder_0();
        }
        return ::jstatic["AnalogInputBuilder.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AnalogInputBuilder.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AnalogInputBuilder.staticGet_instance();
    }
    

    function disable_2(inputProcessorArray, collidableDestroyableDamageableLayer) {
        inputProcessorArray[::Canvas.staticGet_UP()] = ::SpecialUpGameInputProcessor().jinit_SpecialUpGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_DOWN()] = ::SpecialDownGameInputProcessor().jinit_SpecialDownGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_RIGHT()] = ::SpecialRightGameInputProcessor().jinit_SpecialRightGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_LEFT()] = ::SpecialLeftGameInputProcessor().jinit_SpecialLeftGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_KEY_NUM0()] = ::Special1GameInputProcessor().jinit_Special1GameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_KEY_NUM5()] = ::Special3GameInputProcessor().jinit_Special3GameInputProcessor_1(collidableDestroyableDamageableLayer);
    }
    

    function enable_2(inputProcessorArray, collidableDestroyableDamageableLayer) {
        inputProcessorArray[::Canvas.staticGet_UP()] = ::SpecialAnalogUpGameInputProcessor().jinit_SpecialAnalogUpGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_DOWN()] = ::SpecialAnalogDownGameInputProcessor().jinit_SpecialAnalogDownGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_RIGHT()] = ::SpecialAnalogRightGameInputProcessor().jinit_SpecialAnalogRightGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_LEFT()] = ::SpecialAnalogLeftGameInputProcessor().jinit_SpecialAnalogLeftGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_KEY_NUM0()] = ::SpecialAnalogLeftTriggerGameInputProcessor().jinit_SpecialAnalogLeftTriggerGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[::Canvas.staticGet_KEY_NUM5()] = ::SpecialAnalogRightTriggerGameInputProcessor().jinit_SpecialAnalogRightTriggerGameInputProcessor_1(collidableDestroyableDamageableLayer);
    }
}


