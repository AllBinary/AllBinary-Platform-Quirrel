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
// package org.allbinary.input.motion.button

::BasicTouchInputFactory <- class(::JObject) {
    static jclassname = "BasicTouchInputFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicTouchInputFactory"];
    logUtil = null;
    SPECIAL_BUTTON_SEVEN_TESTING_ONLY = null;
    SPECIAL_BUTTON_EIGHT_TESTING_ONLY = null;
    SPECIAL_BUTTON_SIX = null;
    SPECIAL_BUTTON_FIVE = null;
    SPECIAL_BUTTON_FOUR = null;
    SPECIAL_BUTTON_THREE = null;
    SPECIAL_BUTTON_TWO = null;
    SPECIAL_BUTTON_ONE = null;
    UP = null;
    LEFT = null;
    RIGHT = null;
    DOWN = null;
    NONE = null;
    initialized = false;
    list = null;

    function initFields_BasicTouchInputFactory() {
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
        this.initialized = false;
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::BasicTouchInputFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicTouchInputFactory);
            if (!("BasicTouchInputFactory.instance" in ::jstatic)) {
                ::jstatic["BasicTouchInputFactory.instance"] <- null;
                ::jstatic["BasicTouchInputFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["BasicTouchInputFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicTouchInputFactory.jclinitstate[0] != 3) ::jclinit(::BasicTouchInputFactory);
        ::jstatic["BasicTouchInputFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicTouchInputFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::BasicTouchInputFactory.jclinitstate[0] != 3) ::jclinit(::BasicTouchInputFactory);
        if ((::BasicTouchInputFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::BasicTouchInputFactory.staticSet_instance(::BasicTouchInputFactory().jinit_BasicTouchInputFactory_0());
        }
        return ::BasicTouchInputFactory.staticGet_instance();
    }
    

    function jinit_BasicTouchInputFactory_0() {
        if (::BasicTouchInputFactory.jclinitstate[0] != 3) ::jclinit(::BasicTouchInputFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicTouchInputFactory();
        local MAX = ::InputFactory.getInstance_0().MAX;
        this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 41), "Button 7 - Testing Only May Cross Over Key Values");
        this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 42), "Button 8 - Testing Only May Cross Over Key Values");
        this.SPECIAL_BUTTON_SIX = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 30), "Button 6");
        this.SPECIAL_BUTTON_FIVE = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 31), "Button 5");
        this.SPECIAL_BUTTON_FOUR = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 32), "Button 4");
        this.SPECIAL_BUTTON_THREE = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 33), "Button 3");
        this.SPECIAL_BUTTON_TWO = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 34), "Button 2");
        this.SPECIAL_BUTTON_ONE = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 35), "Button 1");
        this.UP = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 36), "Up Button");
        this.LEFT = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 37), "Left Button");
        this.RIGHT = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 38), "Right Button");
        this.DOWN = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 39), "Down Button");
        this.NONE = ::TouchButtonInput().jinit_TouchButtonInput_2(::jint(MAX - 40), "No Button");
        return this;
    }
    

    function init_1(inputToGameKeyMapping) {
        if (!this.initialized) {
            this.initialized = true;
            this.list.add_1(this.UP);
            this.list.add_1(this.LEFT);
            this.list.add_1(this.RIGHT);
            this.list.add_1(this.DOWN);
            this.list.add_1(this.SPECIAL_BUTTON_TWO);
            this.list.add_1(this.SPECIAL_BUTTON_FOUR);
            this.list.add_1(this.SPECIAL_BUTTON_THREE);
            this.list.add_1(this.SPECIAL_BUTTON_ONE);
            this.list.add_1(this.SPECIAL_BUTTON_FIVE);
            this.list.add_1(this.SPECIAL_BUTTON_SIX);
            this.list.add_1(this.SPECIAL_BUTTON_SIX);
            this.list.add_1(this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY);
            this.list.add_1(this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY);
            this.updateAllFromList_2(this.list, inputToGameKeyMapping);
        }
    }
    

    function updateAll_1(inputToGameKeyMapping) {
        this.updateAllFromList_2(this.list, inputToGameKeyMapping);
    }
    

    function updateAllFromList_2(list, inputToGameKeyMapping) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).appendint_1(list.size_0()), "toString_0"), this, "updateAll");
        local touchButtonInput = null;
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            touchButtonInput = list.objectArray[index];
            touchButtonInput.update_1(inputToGameKeyMapping);
        }
    }
    

    function getList_0() {
        return this.list;
    }
}


