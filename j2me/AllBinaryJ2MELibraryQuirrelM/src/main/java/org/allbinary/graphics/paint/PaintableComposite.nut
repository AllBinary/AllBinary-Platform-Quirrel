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

::PaintableComposite <- class(::Paintable) {
    static jclassname = "PaintableComposite";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";
    paintableArray = null;

    function initFields_PaintableComposite() {
        ;
    }
    

    function jinit_PaintableComposite_1(paintableArray) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_PaintableComposite();
        this.paintableArray = paintableArray;
        return this;
    }
    

    function paint_1(graphics) {
        for (local index = ::jint(this.paintableArray.len() - 1); (index >= 0); index--) {
            this.paintableArray[index].paint_1(graphics);
        }
    }
    

    function paintThreed_1(graphics) {
        for (local index = ::jint(this.paintableArray.len() - 1); (index >= 0); index--) {
            this.paintableArray[index].paintThreed_1(graphics);
        }
    }
}


