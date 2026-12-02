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
// package org.allbinary.thread

::NullRunnable <- class(::ARunnable) {
    static jclassname = "NullRunnable";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";

    function initFields_NullRunnable() {
    }
    function staticGet_instance() {
        if (!("NullRunnable.instance" in ::jstatic)) {
            ::jstatic["NullRunnable.instance"] <- null;
            ::jstatic["NullRunnable.instance"] <- ::NullRunnable().jinit_NullRunnable_0();
        }
        return ::jstatic["NullRunnable.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NullRunnable.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NullRunnable.staticGet_instance();
    }
    

    function jinit_NullRunnable_0() {
        ::ARunnable.jinit_ARunnable_0.call(this);
        this.initFields_NullRunnable();
        return this;
    }
}


