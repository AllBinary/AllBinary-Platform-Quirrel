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

::AboutCommandProcessor <- class(::JObject) {
    static jclassname = "AboutCommandProcessor";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";

    function initFields_AboutCommandProcessor() {
    }

    function jinit_AboutCommandProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AboutCommandProcessor();
        return this;
    }
    function staticGet_instance() {
        if (!("AboutCommandProcessor.instance" in ::jstatic)) {
            ::jstatic["AboutCommandProcessor.instance"] <- null;
            ::jstatic["AboutCommandProcessor.instance"] <- ::AboutCommandProcessor().jinit_AboutCommandProcessor_0();
        }
        return ::jstatic["AboutCommandProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AboutCommandProcessor.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AboutCommandProcessor.staticGet_instance();
    }
    

    function process_3(midletCommandListener, command, canvas) {
        midletCommandListener.commandAction_2(command, canvas);
    }
}


