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
    static jclinitstate = [0, "AnalogInputBuilder"];

    function initFields_AnalogInputBuilder() {
    }

    function jinit_AnalogInputBuilder_0() {
        if (::AnalogInputBuilder.jclinitstate[0] != 3) ::jclinit(::AnalogInputBuilder);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnalogInputBuilder();
        return this;
    }
    function staticGet_instance() {
        if (::AnalogInputBuilder.jclinitstate[0] != 3) {
            ::jclinit(::AnalogInputBuilder);
            if (!("AnalogInputBuilder.instance" in ::jstatic)) {
                ::jstatic["AnalogInputBuilder.instance"] <- null;
                ::jstatic["AnalogInputBuilder.instance"] <- ::AnalogInputBuilder().jinit_AnalogInputBuilder_0();
            }
        }
        return ::jstatic["AnalogInputBuilder.instance"];
    }
    function staticSet_instance(value) {
        if (::AnalogInputBuilder.jclinitstate[0] != 3) ::jclinit(::AnalogInputBuilder);
        ::jstatic["AnalogInputBuilder.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AnalogInputBuilder, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AnalogInputBuilder.staticGet_instance();
    }
    

    function disable_2(inputProcessorArray, collidableDestroyableDamageableLayer) {
        { let jix1 = ::Canvas.staticGet_UP(); inputProcessorArray[jix1] = ::SpecialUpGameInputProcessor().jinit_SpecialUpGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_DOWN(); inputProcessorArray[jix1] = ::SpecialDownGameInputProcessor().jinit_SpecialDownGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_RIGHT(); inputProcessorArray[jix1] = ::SpecialRightGameInputProcessor().jinit_SpecialRightGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_LEFT(); inputProcessorArray[jix1] = ::SpecialLeftGameInputProcessor().jinit_SpecialLeftGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM0(); inputProcessorArray[jix1] = ::Special1GameInputProcessor().jinit_Special1GameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM5(); inputProcessorArray[jix1] = ::Special3GameInputProcessor().jinit_Special3GameInputProcessor_1(collidableDestroyableDamageableLayer) };
    }
    

    function enable_2(inputProcessorArray, collidableDestroyableDamageableLayer) {
        { let jix1 = ::Canvas.staticGet_UP(); inputProcessorArray[jix1] = ::SpecialAnalogUpGameInputProcessor().jinit_SpecialAnalogUpGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_DOWN(); inputProcessorArray[jix1] = ::SpecialAnalogDownGameInputProcessor().jinit_SpecialAnalogDownGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_RIGHT(); inputProcessorArray[jix1] = ::SpecialAnalogRightGameInputProcessor().jinit_SpecialAnalogRightGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_LEFT(); inputProcessorArray[jix1] = ::SpecialAnalogLeftGameInputProcessor().jinit_SpecialAnalogLeftGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM0(); inputProcessorArray[jix1] = ::SpecialAnalogLeftTriggerGameInputProcessor().jinit_SpecialAnalogLeftTriggerGameInputProcessor_1(collidableDestroyableDamageableLayer) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM5(); inputProcessorArray[jix1] = ::SpecialAnalogRightTriggerGameInputProcessor().jinit_SpecialAnalogRightTriggerGameInputProcessor_1(collidableDestroyableDamageableLayer) };
    }
}


