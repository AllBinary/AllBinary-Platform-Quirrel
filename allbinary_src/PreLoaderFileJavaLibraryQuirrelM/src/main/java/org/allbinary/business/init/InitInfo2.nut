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
// package org.allbinary.business.init

::InitInfo2 <- class(::JObject) {
    static jclassname = "InitInfo2";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    directory = null;

    function initFields_InitInfo2() {
        this.directory = ::Directory.getInstance_0();
    }

    function jinit_InitInfo2_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitInfo2();
        return this;
    }
    function staticGet_instance() {
        if (!("InitInfo2.instance" in ::jstatic)) {
            ::jstatic["InitInfo2.instance"] <- null;
            ::jstatic["InitInfo2.instance"] <- ::InitInfo2().jinit_InitInfo2_0();
        }
        return ::jstatic["InitInfo2.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["InitInfo2.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::InitInfo2.staticGet_instance();
    }
    

    function isTestHtmlPathValid_1(value) {
        return this.directory.create_1(value);
    }
    

    function isMainPathValid_1(value) {
        return this.directory.create_1(value);
    }
}


