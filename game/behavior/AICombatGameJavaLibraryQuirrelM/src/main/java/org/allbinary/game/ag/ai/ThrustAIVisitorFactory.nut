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
// package org.allbinary.game.ag.ai

::ThrustAIVisitorFactory <- class(::JObject) {
    static jclassname = "ThrustAIVisitorFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThrustAIVisitorFactory"];

    function initFields_ThrustAIVisitorFactory() {
    }

    function jinit_ThrustAIVisitorFactory_0() {
        if (::ThrustAIVisitorFactory.jclinitstate[0] != 3) ::jclinit(::ThrustAIVisitorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThrustAIVisitorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ThrustAIVisitorFactory.jclinitstate[0] != 3) {
            ::jclinit(::ThrustAIVisitorFactory);
            if (!("ThrustAIVisitorFactory.instance" in ::jstatic)) {
                ::jstatic["ThrustAIVisitorFactory.instance"] <- null;
                ::jstatic["ThrustAIVisitorFactory.instance"] <- ::ThrustAIVisitor().jinit_ThrustAIVisitor_0();
            }
        }
        return ::jstatic["ThrustAIVisitorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ThrustAIVisitorFactory.jclinitstate[0] != 3) ::jclinit(::ThrustAIVisitorFactory);
        ::jstatic["ThrustAIVisitorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThrustAIVisitorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ThrustAIVisitorFactory.staticGet_instance();
    }
}


