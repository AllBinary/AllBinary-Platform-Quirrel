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
// package org.allbinary.logic

//ActualPlatform
::StdUtil <- class(::JObject) {
    static jclassname = "StdUtil";
    static jpackage = "org.allbinary.logic";
    static jinterfaces = " ";
    EMPTY_VECTOR = null;
    NULL_TABLE = null;
    NULL_MAP = null;

    function initFields_StdUtil() {
        this.EMPTY_VECTOR = this.createVector_0();
        this.NULL_TABLE = this.createHashtable_0();
        this.NULL_MAP = this.createHashMap_0();
    }

    function jinit_StdUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StdUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("StdUtil.instance" in ::jstatic)) {
            ::jstatic["StdUtil.instance"] <- null;
            ::jstatic["StdUtil.instance"] <- ::StdUtil().jinit_StdUtil_0();
        }
        return ::jstatic["StdUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["StdUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::StdUtil.staticGet_instance();
    }
    

    function createStack_0() {
        return ::ABStack().jinit_ABStack_0();
    }
    

    function createVector_0() {
        return ::ABVector().jinit_ABVector_0();
    }
    

    function createHashtable_0() {
        return ::ABHashtable().jinit_ABHashtable_0();
    }
    

    function createHashMap_0() {
        return ::ABHashMap().jinit_ABHashMap_0();
    }
}


