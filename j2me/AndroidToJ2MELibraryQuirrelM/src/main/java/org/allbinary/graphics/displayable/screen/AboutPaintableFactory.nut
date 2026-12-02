/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
// package org.allbinary.graphics.displayable.screen

::AboutPaintableFactory <- class(::JObject) {
    static jclassname = "AboutPaintableFactory";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";
    paintableArray = null;

    function initFields_AboutPaintableFactory() {
        this.paintableArray = [::NullPaintable.getInstance_0()];
    }

    function jinit_AboutPaintableFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AboutPaintableFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("AboutPaintableFactory.instance" in ::jstatic)) {
            ::jstatic["AboutPaintableFactory.instance"] <- null;
            ::jstatic["AboutPaintableFactory.instance"] <- ::AboutPaintableFactory().jinit_AboutPaintableFactory_0();
        }
        return ::jstatic["AboutPaintableFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AboutPaintableFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AboutPaintableFactory.staticGet_instance();
    }
}


