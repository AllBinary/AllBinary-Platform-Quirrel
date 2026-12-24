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

::TouchScreenFactory <- class(::JObject) {
    static jclassname = "TouchScreenFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchScreenFactory"];
    logUtil = null;
    touch = false;
    multiTouch = false;
    multiTouchDistinct = false;
    touchScreenType = null;

    function initFields_TouchScreenFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        this.touchScreenType = ::TouchScreenTypesFactory.getInstance_0().NOTOUCH;
    }
    function staticGet_SINGLETON() {
        if (::TouchScreenFactory.jclinitstate[0] != 3) {
            ::jclinit(::TouchScreenFactory);
            if (!("TouchScreenFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["TouchScreenFactory.SINGLETON"] <- null;
                ::jstatic["TouchScreenFactory.SINGLETON"] <- ::TouchScreenFactory().jinit_TouchScreenFactory_0();
            }
        }
        return ::jstatic["TouchScreenFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::TouchScreenFactory.jclinitstate[0] != 3) ::jclinit(::TouchScreenFactory);
        ::jstatic["TouchScreenFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchScreenFactory, ["SINGLETON"]);
    }
    

    function jinit_TouchScreenFactory_0() {
        if (::TouchScreenFactory.jclinitstate[0] != 3) ::jclinit(::TouchScreenFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchScreenFactory();
        try {
            this.setTouch_1(true);
            this.setMultiTouch_1(false);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, ::TouchScreenFactory.staticGet_SINGLETON(), commonStrings.GET_INSTANCE, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getInstance_0() {
        return ::TouchScreenFactory.staticGet_SINGLETON();
    }
    

    function setMultiTouch_1(multiTouch) {
        this.multiTouch = multiTouch;
    }
    

    function isMultiTouch_0() {
        return this.multiTouch;
    }
    

    function setTouch_1(touch) {
        this.touch = touch;
    }
    

    function isTouch_0() {
        return this.touch;
    }
    

    function setMultiTouchDistinct_1(multiTouchDistinct) {
        this.multiTouchDistinct = multiTouchDistinct;
    }
    

    function isMultiTouchDistinct_0() {
        return this.multiTouchDistinct;
    }
    

    function setTouchScreenType_1(touchScreenType) {
        this.touchScreenType = touchScreenType;
    }
    

    function getTouchScreenType_0() {
        return this.touchScreenType;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("TouchScreen: ");
        stringBuffer.appendboolean_1(this.isTouch_0());
        stringBuffer.append_1(" MultiTouch: ");
        stringBuffer.appendboolean_1(this.isMultiTouch_0());
        stringBuffer.append_1(" Distinct MultiTouch: ");
        stringBuffer.appendboolean_1(this.isMultiTouchDistinct_0());
        stringBuffer.append_1(" TouchScreenType: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.getTouchScreenType_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
}


