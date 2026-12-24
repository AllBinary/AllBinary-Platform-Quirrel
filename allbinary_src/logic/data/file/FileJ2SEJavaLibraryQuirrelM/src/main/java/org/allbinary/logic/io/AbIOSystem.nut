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
// package org.allbinary.logic.io

::AbIOSystem <- class(::JObject) {
    static jclassname = "AbIOSystem";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbIOSystem"];
    type_ = null;

    function initFields_AbIOSystem() {
        this.type_ = "java.io";
    }

    function jinit_AbIOSystem_0() {
        if (::AbIOSystem.jclinitstate[0] != 3) ::jclinit(::AbIOSystem);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbIOSystem();
        return this;
    }
    function staticGet_instance() {
        if (::AbIOSystem.jclinitstate[0] != 3) {
            ::jclinit(::AbIOSystem);
            if (!("AbIOSystem.instance" in ::jstatic)) {
                ::jstatic["AbIOSystem.instance"] <- null;
                ::jstatic["AbIOSystem.instance"] <- ::AbIOSystem().jinit_AbIOSystem_0();
            }
        }
        return ::jstatic["AbIOSystem.instance"];
    }
    function staticSet_instance(value) {
        if (::AbIOSystem.jclinitstate[0] != 3) ::jclinit(::AbIOSystem);
        ::jstatic["AbIOSystem.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbIOSystem, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbIOSystem.staticGet_instance();
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function isType_1(type_) {
        if ((::jcall(this.type_, "compareTo_1", type_) == 0)) {
            return true;
        } else {
            return false;
        }
    }
}


