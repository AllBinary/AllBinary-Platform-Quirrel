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

::CancelTouchButtonInputFactory <- class(::JObject) {
    static jclassname = "CancelTouchButtonInputFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "CancelTouchButtonInputFactory"];
    cancelInputArray = null;

    function initFields_CancelTouchButtonInputFactory() {
        this.cancelInputArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
    }
    function staticGet_instance() {
        if (::CancelTouchButtonInputFactory.jclinitstate[0] != 3) {
            ::jclinit(::CancelTouchButtonInputFactory);
            if (!("CancelTouchButtonInputFactory.instance" in ::jstatic)) {
                ::jstatic["CancelTouchButtonInputFactory.instance"] <- null;
                ::jstatic["CancelTouchButtonInputFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["CancelTouchButtonInputFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::CancelTouchButtonInputFactory.jclinitstate[0] != 3) ::jclinit(::CancelTouchButtonInputFactory);
        ::jstatic["CancelTouchButtonInputFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CancelTouchButtonInputFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::CancelTouchButtonInputFactory.jclinitstate[0] != 3) ::jclinit(::CancelTouchButtonInputFactory);
        if ((::CancelTouchButtonInputFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::CancelTouchButtonInputFactory.staticSet_instance(::CancelTouchButtonInputFactory().jinit_CancelTouchButtonInputFactory_0());
        }
        return ::CancelTouchButtonInputFactory.staticGet_instance();
    }
    

    function jinit_CancelTouchButtonInputFactory_0() {
        if (::CancelTouchButtonInputFactory.jclinitstate[0] != 3) ::jclinit(::CancelTouchButtonInputFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CancelTouchButtonInputFactory();
        local basicTouchInputFactory = ::BasicTouchInputFactory.getInstance_0();
        for (local index = ::jint(this.cancelInputArray.len() - 1); (index >= 0); index--) {
            this.cancelInputArray[index] = basicTouchInputFactory.NONE;
        }
        this.cancelInputArray[basicTouchInputFactory.UP.getSourceId_0()] = basicTouchInputFactory.DOWN;
        this.cancelInputArray[basicTouchInputFactory.DOWN.getSourceId_0()] = basicTouchInputFactory.UP;
        this.cancelInputArray[basicTouchInputFactory.LEFT.getSourceId_0()] = basicTouchInputFactory.RIGHT;
        this.cancelInputArray[basicTouchInputFactory.RIGHT.getSourceId_0()] = basicTouchInputFactory.LEFT;
        return this;
    }
    

    function getCancel_1(touchButtonInput) {
        return this.cancelInputArray[touchButtonInput.getSourceId_0()];
    }
}


