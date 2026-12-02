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
// package org.osgi.framework

::NullServiceReference <- class(::JObject) {
    static jclassname = "NullServiceReference";
    static jpackage = "org.osgi.framework";
    static jinterfaces = " ";

    function initFields_NullServiceReference() {
    }

    function jinit_NullServiceReference_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullServiceReference();
        return this;
    }
    

    function getProperty_1(key) {
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
    

    function getPropertyKeys_0() {
        return ::StringUtil.getInstance_0().getArrayInstance_0();
    }
    

    function compareTo_1(o) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


