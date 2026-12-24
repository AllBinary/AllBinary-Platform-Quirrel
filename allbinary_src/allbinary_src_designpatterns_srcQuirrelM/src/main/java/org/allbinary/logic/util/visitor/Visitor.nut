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
// package org.allbinary.logic.util.visitor

::Visitor <- class(::JObject) {
    static jclassname = "Visitor";
    static jpackage = "org.allbinary.logic.util.visitor";
    static jinterfaces = " VisitorInterface ";
    static jclinitstate = [0, "Visitor"];
    nullUtil = null;

    function initFields_Visitor() {
        this.nullUtil = ::NullUtil.getInstance_0();
    }

    function jinit_Visitor_0() {
        if (::Visitor.jclinitstate[0] != 3) ::jclinit(::Visitor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Visitor();
        return this;
    }
    function staticGet_instance() {
        if (::Visitor.jclinitstate[0] != 3) {
            ::jclinit(::Visitor);
            if (!("Visitor.instance" in ::jstatic)) {
                ::jstatic["Visitor.instance"] <- null;
                ::jstatic["Visitor.instance"] <- ::Visitor().jinit_Visitor_0();
            }
        }
        return ::jstatic["Visitor.instance"];
    }
    function staticSet_instance(value) {
        if (::Visitor.jclinitstate[0] != 3) ::jclinit(::Visitor);
        ::jstatic["Visitor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Visitor, ["instance"]);
    }
    

    function visit_1(anyType) {
        return this.nullUtil.NULL_OBJECT;
    }
    

    function getInstance_0() {
        return ::Visitor.staticGet_instance();
    }
}


