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
// package org.allbinary.graphics.displayable.screen

::ScreenRepaintProcessorFactory <- class(::JObject) {
    static jclassname = "ScreenRepaintProcessorFactory";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScreenRepaintProcessorFactory"];

    function initFields_ScreenRepaintProcessorFactory() {
    }
    function staticGet_instance() {
        if (::ScreenRepaintProcessorFactory.jclinitstate[0] != 3) {
            ::jclinit(::ScreenRepaintProcessorFactory);
            if (!("ScreenRepaintProcessorFactory.instance" in ::jstatic)) {
                ::jstatic["ScreenRepaintProcessorFactory.instance"] <- null;
                ::jstatic["ScreenRepaintProcessorFactory.instance"] <- ::ScreenRepaintProcessorFactory().jinit_ScreenRepaintProcessorFactory_0();
            }
        }
        return ::jstatic["ScreenRepaintProcessorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ScreenRepaintProcessorFactory.jclinitstate[0] != 3) ::jclinit(::ScreenRepaintProcessorFactory);
        ::jstatic["ScreenRepaintProcessorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScreenRepaintProcessorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScreenRepaintProcessorFactory.staticGet_instance();
    }
    

    function jinit_ScreenRepaintProcessorFactory_0() {
        if (::ScreenRepaintProcessorFactory.jclinitstate[0] != 3) ::jclinit(::ScreenRepaintProcessorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenRepaintProcessorFactory();
        return this;
    }
    

    function create_1(displayable) {
        if (!::J2MEUtil.isJ2ME_0()) {
            return ::ScreenRepaintProcessor().jinit_ScreenRepaintProcessor_1(displayable);
        } else {
            return ::Processor.getInstance_0();
        }
    }
}


