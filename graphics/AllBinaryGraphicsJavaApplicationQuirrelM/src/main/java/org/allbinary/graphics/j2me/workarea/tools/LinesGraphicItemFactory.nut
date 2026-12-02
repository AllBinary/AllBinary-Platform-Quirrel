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
// package org.allbinary.graphics.j2me.workarea.tools

::LinesGraphicItemFactory <- class(::JObject) {
    static jclassname = "LinesGraphicItemFactory";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " GraphicsItemInterfaceFactoryInterface ";

    function initFields_LinesGraphicItemFactory() {
    }

    function jinit_LinesGraphicItemFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinesGraphicItemFactory();
        return this;
    }
    

    function getInstance_1(canvasJPanel) {
        return ::LinesGraphicItem().jinit_LinesGraphicItem_0();
    }
}


