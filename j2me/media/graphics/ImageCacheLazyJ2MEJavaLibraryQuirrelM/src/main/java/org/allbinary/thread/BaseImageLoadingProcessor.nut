/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::BaseImageLoadingProcessor <- class(::JObject) {
    static jclassname = "BaseImageLoadingProcessor";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";

    function initFields_BaseImageLoadingProcessor() {
    }

    function jinit_BaseImageLoadingProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseImageLoadingProcessor();
        return this;
    }
    function staticGet_instance() {
        if (!("BaseImageLoadingProcessor.instance" in ::jstatic)) {
            ::jstatic["BaseImageLoadingProcessor.instance"] <- null;
            ::jstatic["BaseImageLoadingProcessor.instance"] <- ::BaseImageLoadingProcessor().jinit_BaseImageLoadingProcessor_0();
        }
        return ::jstatic["BaseImageLoadingProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["BaseImageLoadingProcessor.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::BaseImageLoadingProcessor.staticGet_instance();
    }
    

    function runTask_0() {
    }
}


