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
    

    function jinit_ABHashtable_1(initialCapacity) {
        ::Hashtable.jinit_Hashtable_1.call(this, initialCapacity);
        this.initFields_ABHashtable();
        return this;
    }
    

    function jinit_ABHashtable_0() {
        ::Hashtable.jinit_Hashtable_0.call(this);
        this.initFields_ABHashtable();
        return this;
    }
}


