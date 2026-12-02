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
// package org.allbinary.game.displayable.canvas

::NullWaitGameRunnable <- class(::GameRunnable) {
    static jclassname = "NullWaitGameRunnable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_NullWaitGameRunnable() {
    }

    function jinit_NullWaitGameRunnable_0() {
        ::GameRunnable.jinit_GameRunnable_0.call(this);
        this.initFields_NullWaitGameRunnable();
        return this;
    }
    function staticGet_instance() {
        if (!("NullWaitGameRunnable.instance" in ::jstatic)) {
            ::jstatic["NullWaitGameRunnable.instance"] <- null;
            ::jstatic["NullWaitGameRunnable.instance"] <- ::NullWaitGameRunnable().jinit_NullWaitGameRunnable_0();
        }
        return ::jstatic["NullWaitGameRunnable.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NullWaitGameRunnable.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NullWaitGameRunnable.staticGet_instance();
    }
}


