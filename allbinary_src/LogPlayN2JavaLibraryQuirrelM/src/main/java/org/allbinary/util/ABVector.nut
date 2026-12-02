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

::ABVector <- class(::Vector) {
    static jclassname = "ABVector";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";

    function initFields_ABVector() {
    }

    function jinit_ABVector_0() {
        ::Vector.jinit_Vector_0.call(this);
        this.initFields_ABVector();
        return this;
    }
    

    function ensureCapacity_1(minCapacity) {
        ::Vector.ensureCapacity_1.call(this, minCapacity);
    }
    

    function capacity_0() {
        return ::Vector.capacity_0.call(this);
    }
    

    function size_0() {
        return ::Vector.size_0.call(this);
    }
    

    function isEmpty_0() {
        return ::Vector.isEmpty_0.call(this);
    }
    

    function contains_1(obj) {
        return ::Vector.contains_1.call(this, obj);
    }
    

    function indexOf_1(obj) {
        return ::Vector.indexOf_1.call(this, obj);
    }
    

    function lastIndexOf_1(obj) {
        return ::Vector.lastIndexOf_1.call(this, obj);
    }
    

    function elementAt_1(index) {
        return ::Vector.elementAt_1.call(this, index);
    }
    

    function firstElement_0() {
        return ::Vector.firstElement_0.call(this);
    }
    

    function lastElement_0() {
        return ::Vector.lastElement_0.call(this);
    }
    

    function setElementAt_2(obj, index) {
        ::Vector.setElementAt_2.call(this, obj, index);
    }
    

    function removeElementAt_1(index) {
        ::Vector.removeElementAt_1.call(this, index);
    }
    

    function addElement_1(obj) {
        ::Vector.addElement_1.call(this, obj);
    }
    

    function insertElementAt_2(obj, index) {
        ::Vector.insertElementAt_2.call(this, obj, index);
    }
    

    function removeElement_1(obj) {
        return ::Vector.removeElement_1.call(this, obj);
    }
    

    function removeAllElements_0() {
        ::Vector.removeAllElements_0.call(this);
    }
    

    function clone_0() {
        return ::Vector.clone_0.call(this);
    }
    

    function toArray_0() {
        return ::Vector.toArray_0.call(this);
    }
    

    function set_2(index, element) {
        return ::Vector.set_2.call(this, index, element);
    }
    

    function add_1(element) {
        return ::Vector.add_1.call(this, element);
    }
    

    // jquirrel overload: Any
    function remove_1(obj) {
        return ::Vector.remove_1.call(this, obj);
    }
    

    function add_2(index, element) {
        ::Vector.add_2.call(this, index, element);
    }
    

    // jquirrel overload: int
    // Quirrel: remove_1 (index) left out: Java overloads with the same arity and the same body as the remove_1 above (Quirrel rejects a duplicate class member)
    

    function clear_0() {
        ::Vector.clear_0.call(this);
    }
    

    function equals_1(obj) {
        return ::Vector.equals_1.call(this, obj);
    }
    

    function hashCode_0() {
        return ::Vector.hashCode_0.call(this);
    }
    

    function toString_0() {
        return ::Vector.toString_0.call(this);
    }
    

    function removeRange_2(fromIndex, toIndex) {
        ::Vector.removeRange_2.call(this, fromIndex, toIndex);
    }
}


