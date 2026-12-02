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

::ABStack <- class(::Stack) {
    static jclassname = "ABStack";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";

    function initFields_ABStack() {
    }

    function jinit_ABStack_0() {
        ::Stack.jinit_Stack_0.call(this);
        this.initFields_ABStack();
        return this;
    }
    

    function push_1(item) {
        return ::Stack.push_1.call(this, item);
    }
    

    function pop_0() {
        return ::Stack.pop_0.call(this);
    }
    

    function peek_0() {
        return ::Stack.peek_0.call(this);
    }
    

    function empty_0() {
        return ::Stack.empty_0.call(this);
    }
    

    function search_1(obj) {
        return ::Stack.search_1.call(this, obj);
    }
    

    function removeElement_1(obj) {
        return ::Stack.removeElement_1.call(this, obj);
    }
}


