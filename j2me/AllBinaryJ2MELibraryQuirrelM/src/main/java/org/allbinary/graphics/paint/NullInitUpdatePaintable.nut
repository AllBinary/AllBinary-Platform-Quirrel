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

::NullInitUpdatePaintable <- class(::InitUpdatePaintable) {
    static jclassname = "NullInitUpdatePaintable";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullInitUpdatePaintable"];

    function initFields_NullInitUpdatePaintable() {
    }
    function staticGet_SINGLETON() {
        if (::NullInitUpdatePaintable.jclinitstate[0] != 3) {
            ::jclinit(::NullInitUpdatePaintable);
            if (!("NullInitUpdatePaintable.SINGLETON" in ::jstatic)) {
                ::jstatic["NullInitUpdatePaintable.SINGLETON"] <- null;
                ::jstatic["NullInitUpdatePaintable.SINGLETON"] <- ::NullInitUpdatePaintable().jinit_NullInitUpdatePaintable_0();
            }
        }
        return ::jstatic["NullInitUpdatePaintable.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NullInitUpdatePaintable.jclinitstate[0] != 3) ::jclinit(::NullInitUpdatePaintable);
        ::jstatic["NullInitUpdatePaintable.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullInitUpdatePaintable, ["SINGLETON"]);
    }
    

    function jinit_NullInitUpdatePaintable_0() {
        if (::NullInitUpdatePaintable.jclinitstate[0] != 3) ::jclinit(::NullInitUpdatePaintable);
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_NullInitUpdatePaintable();
        return this;
    }
    

    function getInstance_0() {
        return ::NullInitUpdatePaintable.staticGet_SINGLETON();
    }
}


