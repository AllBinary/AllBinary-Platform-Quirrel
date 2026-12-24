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

::CurrentlyPressedTouchButtonSingleton <- class(::JObject) {
    static jclassname = "CurrentlyPressedTouchButtonSingleton";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "CurrentlyPressedTouchButtonSingleton"];
    list = null;

    function initFields_CurrentlyPressedTouchButtonSingleton() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::CurrentlyPressedTouchButtonSingleton.jclinitstate[0] != 3) {
            ::jclinit(::CurrentlyPressedTouchButtonSingleton);
            if (!("CurrentlyPressedTouchButtonSingleton.instance" in ::jstatic)) {
                ::jstatic["CurrentlyPressedTouchButtonSingleton.instance"] <- null;
                ::jstatic["CurrentlyPressedTouchButtonSingleton.instance"] <- ::CurrentlyPressedTouchButtonSingleton().jinit_CurrentlyPressedTouchButtonSingleton_0();
            }
        }
        return ::jstatic["CurrentlyPressedTouchButtonSingleton.instance"];
    }
    function staticSet_instance(value) {
        if (::CurrentlyPressedTouchButtonSingleton.jclinitstate[0] != 3) ::jclinit(::CurrentlyPressedTouchButtonSingleton);
        ::jstatic["CurrentlyPressedTouchButtonSingleton.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CurrentlyPressedTouchButtonSingleton, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CurrentlyPressedTouchButtonSingleton.staticGet_instance();
    }
    

    function jinit_CurrentlyPressedTouchButtonSingleton_0() {
        if (::CurrentlyPressedTouchButtonSingleton.jclinitstate[0] != 3) ::jclinit(::CurrentlyPressedTouchButtonSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CurrentlyPressedTouchButtonSingleton();
        return this;
    }
    

    function size_0() {
        return this.list.size_0();
    }
    

    function removeAt_1(index) {
        return this.list.removeAt_1(index);
    }
    

    function remove_1(touchButtonInput) {
        return this.list.remove_1(touchButtonInput);
    }
    

    function get_1(index) {
        return this.list.objectArray[index];
    }
    

    function contains_1(touchButtonInput) {
        return ::jcall(this.list, "contains_1", touchButtonInput);
    }
    

    function add_1(touchButtonInput) {
        this.list.add_1(touchButtonInput);
    }
}


