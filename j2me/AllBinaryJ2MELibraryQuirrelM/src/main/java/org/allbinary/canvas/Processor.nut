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
// package org.allbinary.canvas

::Processor <- class(::JObject) {
    static jclassname = "Processor";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "Processor"];

    function initFields_Processor() {
    }

    function jinit_Processor_0() {
        if (::Processor.jclinitstate[0] != 3) ::jclinit(::Processor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Processor();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::Processor.jclinitstate[0] != 3) {
            ::jclinit(::Processor);
            if (!("Processor.SINGLETON" in ::jstatic)) {
                ::jstatic["Processor.SINGLETON"] <- null;
                ::jstatic["Processor.SINGLETON"] <- ::Processor().jinit_Processor_0();
            }
        }
        return ::jstatic["Processor.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::Processor.jclinitstate[0] != 3) ::jclinit(::Processor);
        ::jstatic["Processor.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Processor, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::Processor.staticGet_SINGLETON();
    }
    

    function process_0() {
    }
    

    function processt_1(timeDelta) {
    }
}


