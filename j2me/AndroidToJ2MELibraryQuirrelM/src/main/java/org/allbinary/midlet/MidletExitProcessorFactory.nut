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
// package org.allbinary.midlet

::MidletExitProcessorFactory <- class(::JObject) {
    static jclassname = "MidletExitProcessorFactory";
    static jpackage = "org.allbinary.midlet";
    static jinterfaces = " ";

    function initFields_MidletExitProcessorFactory() {
    }

    function jinit_MidletExitProcessorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MidletExitProcessorFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("MidletExitProcessorFactory.instance" in ::jstatic)) {
            ::jstatic["MidletExitProcessorFactory.instance"] <- null;
            ::jstatic["MidletExitProcessorFactory.instance"] <- ::MidletExitProcessorFactory().jinit_MidletExitProcessorFactory_0();
        }
        return ::jstatic["MidletExitProcessorFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["MidletExitProcessorFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::MidletExitProcessorFactory.staticGet_instance();
    }
    

    function getExitInstance_1(midlet) {
        if ((::AppletUtil.isAppletLoader_1(midlet) || ::J2MEUtil.isJ2ME_0())) {
            return ::Processor.getInstance_0();
        } else {
            return ::MidletExitProcessor().jinit_MidletExitProcessor_1(midlet);
        }
    }
}


