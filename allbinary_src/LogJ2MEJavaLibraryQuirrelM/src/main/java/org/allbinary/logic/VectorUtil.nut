/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

::VectorUtil <- class(::JObject) {
    static jclassname = "VectorUtil";
    static jpackage = "org.allbinary.logic";
    static jinterfaces = " ";

    function initFields_VectorUtil() {
    }

    function jinit_VectorUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("VectorUtil.instance" in ::jstatic)) {
            ::jstatic["VectorUtil.instance"] <- null;
            ::jstatic["VectorUtil.instance"] <- ::VectorUtil().jinit_VectorUtil_0();
        }
        return ::jstatic["VectorUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["VectorUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::VectorUtil.staticGet_instance();
    }
    

    function getSize_1(anyType) {
        local vector = anyType;
        return vector.size_0();
    }
    

    function elementAt_2(anyType, index) {
        local vector = anyType;
        return vector.elementAt_1(index);
    }
}


