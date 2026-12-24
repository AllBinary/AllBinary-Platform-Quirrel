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
// package org.allbinary.game.input.event

::GameKeyEventFactory <- class(::JObject) {
    static jclassname = "GameKeyEventFactory";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKeyEventFactory"];
    logUtil = null;
    TOUCH_BUTTON_SOURCE_ID = 0;
    MOTION_GESTURE_SOURCE_ID = 0;
    MAX_SOURCES = 0;
    ARRAY = null;

    function initFields_GameKeyEventFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.TOUCH_BUTTON_SOURCE_ID = 2;
        this.MOTION_GESTURE_SOURCE_ID = 3;
        this.MAX_SOURCES = 4;
        this.ARRAY = ::jnewarray2(this.MAX_SOURCES, ::InputFactory.getInstance_0().MAX, null);
    }
    function staticGet_instance() {
        if (::GameKeyEventFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameKeyEventFactory);
            if (!("GameKeyEventFactory.instance" in ::jstatic)) {
                ::jstatic["GameKeyEventFactory.instance"] <- null;
                ::jstatic["GameKeyEventFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameKeyEventFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameKeyEventFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyEventFactory);
        ::jstatic["GameKeyEventFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKeyEventFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameKeyEventFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyEventFactory);
        if ((::GameKeyEventFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameKeyEventFactory.staticSet_instance(::GameKeyEventFactory().jinit_GameKeyEventFactory_0());
        }
        return ::GameKeyEventFactory.staticGet_instance();
    }
    

    function jinit_GameKeyEventFactory_0() {
        if (::GameKeyEventFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyEventFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameKeyEventFactory();
        return this;
    }
    

    function init_0() {
        local nullUtil = ::NullUtil.getInstance_0();
        local size = ::InputFactory.getInstance_0().MAX;
        for (local index = this.MAX_SOURCES; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            for (local index2 = size; ((--index2 == -2147483649 ? (index2 += 4294967296) : index2) >= 0); ) {
                this.ARRAY[index][index2] = ::GameKeyEvent.createEvent_3(nullUtil.NULL_OBJECT, index, index2);
            }
        }
    }
    

    function getInstanceForKey_2(anyType, key) {
        local gameKeyEvent = this.ARRAY[anyType.getSourceId_0()][key];
        return gameKeyEvent;
    }
    

    function getInstanceForInput_2(anyType, input) {
        local gameKeyEvent = this.ARRAY[anyType.getSourceId_0()][input.getId_0()];
        return gameKeyEvent;
    }
}


