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

::StringLocationPaintable <- class(::LocationPaintable) {
    static jclassname = "StringLocationPaintable";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";
    value = null;

    function initFields_StringLocationPaintable() {
        ;
    }
    

    function jinit_StringLocationPaintable_1(value) {
        ::LocationPaintable.jinit_LocationPaintable_0.call(this);
        this.initFields_StringLocationPaintable();
        this.value = value;
        return this;
    }
    

    function paintXY_3(graphics, x, y) {
        graphics.drawString_4(this.value, x, y, 0);
    }
}


