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
// package org.allbinary.resources

::KeyValueFactory <- class(::JObject) {
    static jclassname = "KeyValueFactory";
    static jpackage = "org.allbinary.resources";
    static jinterfaces = " ";
    MAP = null;

    function initFields_KeyValueFactory() {
        this.MAP = ::StdUtil.getInstance_0().createHashtable_0();
    }

    function jinit_KeyValueFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyValueFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("KeyValueFactory.instance" in ::jstatic)) {
            ::jstatic["KeyValueFactory.instance"] <- null;
            ::jstatic["KeyValueFactory.instance"] <- ::KeyValueFactory().jinit_KeyValueFactory_0();
        }
        return ::jstatic["KeyValueFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["KeyValueFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::KeyValueFactory.staticGet_instance();
    }
    

    function get_1(key) {
        if (!this.MAP.containsKey_1(key)) {
            return key;
        }
        return this.MAP.get_1(key);
    }
}


