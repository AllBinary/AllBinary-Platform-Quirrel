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
// package org.allbinary.game.layer

::PaintableLayerComposite <- class(::Paintable) {
    static jclassname = "PaintableLayerComposite";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    paintableArray = null;

    function initFields_PaintableLayerComposite() {
        ;
    }
    

    function jinit_PaintableLayerComposite_1(paintableArray) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_PaintableLayerComposite();
        this.paintableArray = paintableArray;
        return this;
    }
    

    function paint_1(graphics) {
        for (local index = this.paintableArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.paintableArray[index].paint_1(graphics);
        }
    }
    

    function paintThreed_1(graphics) {
        local paintableInterface = null;
        for (local index = this.paintableArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            paintableInterface = this.paintableArray[index];
            paintableInterface.paintThreed_1(graphics);
        }
    }
}


