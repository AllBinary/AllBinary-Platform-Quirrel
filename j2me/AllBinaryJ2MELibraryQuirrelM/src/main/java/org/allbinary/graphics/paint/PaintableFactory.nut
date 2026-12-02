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

::PaintableFactory <- class(::JObject) {
    static jclassname = "PaintableFactory";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";

    function initFields_PaintableFactory() {
    }

    function jinit_PaintableFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaintableFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::NullPaintable.getInstance_0();
    }
}


