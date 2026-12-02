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
// package org.allbinary.util

::ABHashtable <- class(::Hashtable) {
    static jclassname = "ABHashtable";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";

    function initFields_ABHashtable() {
    }
    

    function jinit_ABHashtable_0() {
        ::Hashtable.jinit_Hashtable_0.call(this);
        this.initFields_ABHashtable();
        return this;
    }
    

    function size_0() {
        return ::Hashtable.size_0.call(this);
    }
    

    function isEmpty_0() {
        return ::Hashtable.isEmpty_0.call(this);
    }
    

    function elements_0() {
        return ::Hashtable.elements_0.call(this);
    }
    

    function contains_1(value) {
        return ::Hashtable.contains_1.call(this, value);
    }
    

    function containsValue_1(value) {
        return ::Hashtable.containsValue_1.call(this, value);
    }
    

    function containsKey_1(key) {
        return ::Hashtable.containsKey_1.call(this, key);
    }
    

    function get_1(key) {
        return ::Hashtable.get_1.call(this, key);
    }
    

    function clear_0() {
        ::Hashtable.clear_0.call(this);
    }
    

    function clone_0() {
        return ::Hashtable.clone_0.call(this);
    }
    

    function toString_0() {
        return ::Hashtable.toString_0.call(this);
    }
    

    function equals_1(obj) {
        return ::Hashtable.equals_1.call(this, obj);
    }
    

    function hashCode_0() {
        return ::Hashtable.hashCode_0.call(this);
    }
}


