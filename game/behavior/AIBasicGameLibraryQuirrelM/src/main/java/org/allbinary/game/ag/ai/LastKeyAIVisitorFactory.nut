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

::LastKeyAIVisitorFactory <- class(::JObject) {
    static jclassname = "LastKeyAIVisitorFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    static jclinitstate = [0, "LastKeyAIVisitorFactory"];

    function initFields_LastKeyAIVisitorFactory() {
    }

    function jinit_LastKeyAIVisitorFactory_0() {
        if (::LastKeyAIVisitorFactory.jclinitstate[0] != 3) ::jclinit(::LastKeyAIVisitorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LastKeyAIVisitorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::LastKeyAIVisitorFactory.jclinitstate[0] != 3) {
            ::jclinit(::LastKeyAIVisitorFactory);
            if (!("LastKeyAIVisitorFactory.instance" in ::jstatic)) {
                ::jstatic["LastKeyAIVisitorFactory.instance"] <- null;
                ::jstatic["LastKeyAIVisitorFactory.instance"] <- ::LastKeyAIVisitor().jinit_LastKeyAIVisitor_0();
            }
        }
        return ::jstatic["LastKeyAIVisitorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LastKeyAIVisitorFactory.jclinitstate[0] != 3) ::jclinit(::LastKeyAIVisitorFactory);
        ::jstatic["LastKeyAIVisitorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LastKeyAIVisitorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LastKeyAIVisitorFactory.staticGet_instance();
    }
}


