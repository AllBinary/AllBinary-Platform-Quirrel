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

::TouchScreenTypeFactory <- class(::JObject) {
    static jclassname = "TouchScreenTypeFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchScreenTypeFactory"];

    function initFields_TouchScreenTypeFactory() {
    }

    function jinit_TouchScreenTypeFactory_0() {
        if (::TouchScreenTypeFactory.jclinitstate[0] != 3) ::jclinit(::TouchScreenTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchScreenTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::TouchScreenTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::TouchScreenTypeFactory);
            if (!("TouchScreenTypeFactory.instance" in ::jstatic)) {
                ::jstatic["TouchScreenTypeFactory.instance"] <- null;
                ::jstatic["TouchScreenTypeFactory.instance"] <- ::TouchScreenTypeFactory().jinit_TouchScreenTypeFactory_0();
            }
        }
        return ::jstatic["TouchScreenTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchScreenTypeFactory.jclinitstate[0] != 3) ::jclinit(::TouchScreenTypeFactory);
        ::jstatic["TouchScreenTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchScreenTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchScreenTypeFactory.staticGet_instance();
    }
    

    function update_1(activity) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local touchScreenFactory = ::TouchScreenFactory.getInstance_0();
        local touchScreenTypesFactory = ::TouchScreenTypesFactory.getInstance_0();
        local configuration = activity.getResources_0().getConfiguration_0();
        local touchScreen = configuration.touchscreen;
        if ((touchScreen == ::Configuration.staticGet_TOUCHSCREEN_FINGER())) {
            touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.FINGER);
            if (!touchScreenFactory.isTouch_0()) {
                ::PreLogUtil.put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, commonStrings.PROCESS);
                touchScreenFactory.setTouch_1(true);
            }
        } else if ((touchScreen == ::Configuration.staticGet_TOUCHSCREEN_STYLUS())) {
            touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.STYLUS);
            if (!touchScreenFactory.isTouch_0()) {
                ::PreLogUtil.put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, commonStrings.PROCESS);
                touchScreenFactory.setTouch_1(true);
            }
        } else if ((touchScreen == ::Configuration.staticGet_TOUCHSCREEN_NOTOUCH())) {
            touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.NOTOUCH);
        } else if ((touchScreen == ::Configuration.staticGet_TOUCHSCREEN_UNDEFINED())) {
            touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.UNDEFINED);
        }
    }
}


