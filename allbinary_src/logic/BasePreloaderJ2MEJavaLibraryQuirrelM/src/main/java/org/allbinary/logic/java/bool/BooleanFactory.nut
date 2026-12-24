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
// package org.allbinary.logic.java.bool

::BooleanFactory <- class(::JObject) {
    static jclassname = "BooleanFactory";
    static jpackage = "org.allbinary.logic.java.bool";
    static jinterfaces = " ";
    static jclinitstate = [0, "BooleanFactory"];
    TRUE = null;
    FALSE = null;
    TRUE_STRING = null;
    FALSE_STRING = null;
    YES = null;
    NO = null;

    function initFields_BooleanFactory() {
        this.TRUE = true;
        this.FALSE = false;
        this.TRUE_STRING = ::jcall(this.TRUE, "toString_0");
        this.FALSE_STRING = ::jcall(this.FALSE, "toString_0");
        this.YES = "yes";
        this.NO = "no";
    }

    function jinit_BooleanFactory_0() {
        if (::BooleanFactory.jclinitstate[0] != 3) ::jclinit(::BooleanFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BooleanFactory();
        return this;
    }
    function staticGet_instance() {
        if (::BooleanFactory.jclinitstate[0] != 3) {
            ::jclinit(::BooleanFactory);
            if (!("BooleanFactory.instance" in ::jstatic)) {
                ::jstatic["BooleanFactory.instance"] <- null;
                ::jstatic["BooleanFactory.instance"] <- ::BooleanFactory().jinit_BooleanFactory_0();
            }
        }
        return ::jstatic["BooleanFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BooleanFactory.jclinitstate[0] != 3) ::jclinit(::BooleanFactory);
        ::jstatic["BooleanFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BooleanFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BooleanFactory.staticGet_instance();
    }
    

    function toStringb_1(bool) {
        if (bool) {
            return this.TRUE_STRING;
        } else {
            return this.FALSE_STRING;
        }
    }
}


