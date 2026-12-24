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
// package org.allbinary.game.input

::InputProcessorFactory <- class(::JObject) {
    static jclassname = "InputProcessorFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputProcessorFactory"];
    inputProcessor = null;

    function initFields_InputProcessorFactory() {
        this.inputProcessor = ::InputProcessor().jinit_InputProcessor_0();
    }

    function jinit_InputProcessorFactory_0() {
        if (::InputProcessorFactory.jclinitstate[0] != 3) ::jclinit(::InputProcessorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputProcessorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::InputProcessorFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputProcessorFactory);
            if (!("InputProcessorFactory.instance" in ::jstatic)) {
                ::jstatic["InputProcessorFactory.instance"] <- null;
                ::jstatic["InputProcessorFactory.instance"] <- ::InputProcessorFactory().jinit_InputProcessorFactory_0();
            }
        }
        return ::jstatic["InputProcessorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InputProcessorFactory.jclinitstate[0] != 3) ::jclinit(::InputProcessorFactory);
        ::jstatic["InputProcessorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputProcessorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InputProcessorFactory.staticGet_instance();
    }
    

    function getInputProcessor_0() {
        return this.inputProcessor;
    }
}


