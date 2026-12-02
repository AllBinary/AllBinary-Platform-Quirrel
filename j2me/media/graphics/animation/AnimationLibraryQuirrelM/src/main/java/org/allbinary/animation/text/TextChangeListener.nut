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
// package org.allbinary.animation.text

::TextChangeListener <- class(::JObject) {
    static jclassname = "TextChangeListener";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " ";

    function initFields_TextChangeListener() {
    }

    function jinit_TextChangeListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TextChangeListener();
        return this;
    }
    function staticGet_instance() {
        if (!("TextChangeListener.instance" in ::jstatic)) {
            ::jstatic["TextChangeListener.instance"] <- null;
            ::jstatic["TextChangeListener.instance"] <- ::TextChangeListener().jinit_TextChangeListener_0();
        }
        return ::jstatic["TextChangeListener.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TextChangeListener.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TextChangeListener.staticGet_instance();
    }
    

    function onMeasure_0() {
    }
}


