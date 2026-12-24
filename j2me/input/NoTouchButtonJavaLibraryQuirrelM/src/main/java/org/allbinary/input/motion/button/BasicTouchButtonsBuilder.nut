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

::BasicTouchButtonsBuilder <- class(::BaseTouchInput) {
    static jclassname = "BasicTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicTouchButtonsBuilder"];
    logUtil = null;

    function initFields_BasicTouchButtonsBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_BasicTouchButtonsBuilder_0() {
        if (::BasicTouchButtonsBuilder.jclinitstate[0] != 3) ::jclinit(::BasicTouchButtonsBuilder);
        ::BaseTouchInput.jinit_BaseTouchInput_0.call(this);
        this.initFields_BasicTouchButtonsBuilder();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::BasicTouchButtonsBuilder.jclinitstate[0] != 3) {
            ::jclinit(::BasicTouchButtonsBuilder);
            if (!("BasicTouchButtonsBuilder.SINGLETON" in ::jstatic)) {
                ::jstatic["BasicTouchButtonsBuilder.SINGLETON"] <- null;
                ::jstatic["BasicTouchButtonsBuilder.SINGLETON"] <- ::BasicTouchButtonsBuilder().jinit_BasicTouchButtonsBuilder_0();
            }
        }
        return ::jstatic["BasicTouchButtonsBuilder.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::BasicTouchButtonsBuilder.jclinitstate[0] != 3) ::jclinit(::BasicTouchButtonsBuilder);
        ::jstatic["BasicTouchButtonsBuilder.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicTouchButtonsBuilder, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::BasicTouchButtonsBuilder.staticGet_SINGLETON();
    }
    

    function getList_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.GET_LIST);
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            return list;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


