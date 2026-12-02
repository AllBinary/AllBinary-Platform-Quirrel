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
// package org.allbinary.logic.system.security.licensing

::LockableFeatureFactory <- class(::JObject) {
    static jclassname = "LockableFeatureFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    list = null;

    function initFields_LockableFeatureFactory() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_LockableFeatureFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LockableFeatureFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("LockableFeatureFactory.instance" in ::jstatic)) {
            ::jstatic["LockableFeatureFactory.instance"] <- null;
            ::jstatic["LockableFeatureFactory.instance"] <- ::LockableFeatureFactory().jinit_LockableFeatureFactory_0();
        }
        return ::jstatic["LockableFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LockableFeatureFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LockableFeatureFactory.staticGet_instance();
    }
    

    function getList_0() {
        return this.list;
    }
}


