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
// package org.allbinary.graphics.paint

::NullPaintable <- class(::Paintable) {
    static jclassname = "NullPaintable";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";

    function initFields_NullPaintable() {
    }
    function staticGet_SINGLETON() {
        if (!("NullPaintable.SINGLETON" in ::jstatic)) {
            ::jstatic["NullPaintable.SINGLETON"] <- null;
            ::jstatic["NullPaintable.SINGLETON"] <- ::NullPaintable().jinit_NullPaintable_0();
        }
        return ::jstatic["NullPaintable.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["NullPaintable.SINGLETON"] <- value;
        return value;
    };
    

    function jinit_NullPaintable_0() {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_NullPaintable();
        return this;
    }
    

    function getInstance_0() {
        return ::NullPaintable.staticGet_SINGLETON();
    }
}


