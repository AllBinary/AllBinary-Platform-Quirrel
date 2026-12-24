/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.osgi.framework

::NullServiceReferenceFactory <- class(::JObject) {
    static jclassname = "NullServiceReferenceFactory";
    static jpackage = "org.osgi.framework";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullServiceReferenceFactory"];
    NULL_SERVICE_REFERENCE = null;

    function initFields_NullServiceReferenceFactory() {
        this.NULL_SERVICE_REFERENCE = ::NullServiceReference().jinit_NullServiceReference_0();
    }

    function jinit_NullServiceReferenceFactory_0() {
        if (::NullServiceReferenceFactory.jclinitstate[0] != 3) ::jclinit(::NullServiceReferenceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullServiceReferenceFactory();
        return this;
    }
    function staticGet_instance() {
        if (::NullServiceReferenceFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullServiceReferenceFactory);
            if (!("NullServiceReferenceFactory.instance" in ::jstatic)) {
                ::jstatic["NullServiceReferenceFactory.instance"] <- null;
                ::jstatic["NullServiceReferenceFactory.instance"] <- ::NullServiceReferenceFactory().jinit_NullServiceReferenceFactory_0();
            }
        }
        return ::jstatic["NullServiceReferenceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::NullServiceReferenceFactory.jclinitstate[0] != 3) ::jclinit(::NullServiceReferenceFactory);
        ::jstatic["NullServiceReferenceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullServiceReferenceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NullServiceReferenceFactory.staticGet_instance();
    }
}


