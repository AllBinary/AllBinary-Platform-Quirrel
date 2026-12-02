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

::ABHashMap <- class(::HashMap) {
    static jclassname = "ABHashMap";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";

    function initFields_ABHashMap() {
    }

    function jinit_ABHashMap_0() {
        ::HashMap.jinit_HashMap_0.call(this);
        this.initFields_ABHashMap();
        return this;
    }
    

    function size_0() {
        return ::HashMap.size_0.call(this);
    }
    

    function isEmpty_0() {
        return ::HashMap.isEmpty_0.call(this);
    }
    

    function get_1(key) {
        return ::HashMap.get_1.call(this, key);
    }
    

    function containsKey_1(key) {
        return ::HashMap.containsKey_1.call(this, key);
    }
    

    function put_2(key, value) {
        return ::HashMap.put_2.call(this, key, value);
    }
    

    function putAll_1(map) {
        ::HashMap.putAll_1.call(this, map);
    }
    

    function remove_1(key) {
        return ::HashMap.remove_1.call(this, key);
    }
    

    function clear_0() {
        ::HashMap.clear_0.call(this);
    }
    

    function containsValue_1(value) {
        return ::HashMap.containsValue_1.call(this, value);
    }
    

    function keySet_0() {
        return ::HashMap.keySet_0.call(this);
    }
    

    function entrySet_0() {
        return ::HashMap.entrySet_0.call(this);
    }
    

    function getOrDefault_2(key, defaultValue) {
        return ::HashMap.getOrDefault_2.call(this, key, defaultValue);
    }
    

    function putIfAbsent_2(key, value) {
        return ::HashMap.putIfAbsent_2.call(this, key, value);
    }
    

    function clone_0() {
        return ::HashMap.clone_0.call(this);
    }
}


