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
// package org.allbinary.android

::AndroidInfoFactory <- class(::JObject) {
    static jclassname = "AndroidInfoFactory";
    static jpackage = "org.allbinary.android";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidInfoFactory"];
    version = 0;

    function initFields_AndroidInfoFactory() {
        this.version = ::Integer.parseInt_1(::Build.staticGet_VERSION().SDK);
    }

    function jinit_AndroidInfoFactory_0() {
        if (::AndroidInfoFactory.jclinitstate[0] != 3) ::jclinit(::AndroidInfoFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidInfoFactory();
        return this;
    }
    function staticGet_instance() {
        if (::AndroidInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::AndroidInfoFactory);
            if (!("AndroidInfoFactory.instance" in ::jstatic)) {
                ::jstatic["AndroidInfoFactory.instance"] <- null;
                ::jstatic["AndroidInfoFactory.instance"] <- ::AndroidInfoFactory().jinit_AndroidInfoFactory_0();
            }
        }
        return ::jstatic["AndroidInfoFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AndroidInfoFactory.jclinitstate[0] != 3) ::jclinit(::AndroidInfoFactory);
        ::jstatic["AndroidInfoFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidInfoFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AndroidInfoFactory.staticGet_instance();
    }
    

    function getVersion_0() {
        return this.version;
    }
}


