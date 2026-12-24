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

::TouchButtonsBuilderFactory <- class(::JObject) {
    static jclassname = "TouchButtonsBuilderFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonsBuilderFactory"];

    function initFields_TouchButtonsBuilderFactory() {
    }

    function jinit_TouchButtonsBuilderFactory_0() {
        if (::TouchButtonsBuilderFactory.jclinitstate[0] != 3) ::jclinit(::TouchButtonsBuilderFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchButtonsBuilderFactory();
        return this;
    }
    function staticGet_NO_TOUCH_BUTTON_BUILDER_FACTORY() {
        if (::TouchButtonsBuilderFactory.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonsBuilderFactory);
            if (!("TouchButtonsBuilderFactory.NO_TOUCH_BUTTON_BUILDER_FACTORY" in ::jstatic)) {
                ::jstatic["TouchButtonsBuilderFactory.NO_TOUCH_BUTTON_BUILDER_FACTORY"] <- null;
                ::jstatic["TouchButtonsBuilderFactory.NO_TOUCH_BUTTON_BUILDER_FACTORY"] <- ::TouchButtonsBuilderFactory().jinit_TouchButtonsBuilderFactory_0();
            }
        }
        return ::jstatic["TouchButtonsBuilderFactory.NO_TOUCH_BUTTON_BUILDER_FACTORY"];
    }
    function staticSet_NO_TOUCH_BUTTON_BUILDER_FACTORY(value) {
        if (::TouchButtonsBuilderFactory.jclinitstate[0] != 3) ::jclinit(::TouchButtonsBuilderFactory);
        ::jstatic["TouchButtonsBuilderFactory.NO_TOUCH_BUTTON_BUILDER_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonsBuilderFactory, ["NO_TOUCH_BUTTON_BUILDER_FACTORY"]);
    }
    

    function getInstance_0() {
        return ::NoButtonsTouchInputFactory.getInstance_0();
    }
}


