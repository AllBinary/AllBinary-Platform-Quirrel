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
// package org.allbinary.android.view

::AllBinaryRenderer <- class(::JObject) {
    static jclassname = "AllBinaryRenderer";
    static jpackage = "org.allbinary.android.view";
    static jinterfaces = " ";

    function initFields_AllBinaryRenderer() {
    }

    function jinit_AllBinaryRenderer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryRenderer();
        return this;
    }
    function staticGet_instance() {
        if (!("AllBinaryRenderer.instance" in ::jstatic)) {
            ::jstatic["AllBinaryRenderer.instance"] <- null;
            ::jstatic["AllBinaryRenderer.instance"] <- ::AllBinaryRenderer().jinit_AllBinaryRenderer_0();
        }
        return ::jstatic["AllBinaryRenderer.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AllBinaryRenderer.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AllBinaryRenderer.staticGet_instance();
    }
    

    function setRunnable_1(runnable) {
    }
    

    function clearRunnable_0() {
    }
}


