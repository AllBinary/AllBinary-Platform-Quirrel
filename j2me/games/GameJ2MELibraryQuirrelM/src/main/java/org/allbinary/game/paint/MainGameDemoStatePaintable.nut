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
// package org.allbinary.game.paint

::MainGameDemoStatePaintable <- class(::Paintable) {
    static jclassname = "MainGameDemoStatePaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " ";
    ownershipPaintableInterface = null;
    menuPaintableInterface = null;

    function initFields_MainGameDemoStatePaintable() {
        ;
        ;
    }
    

    function jinit_MainGameDemoStatePaintable_2(ownershipPaintableInterface, menuPaintableInterface) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_MainGameDemoStatePaintable();
        this.ownershipPaintableInterface = ownershipPaintableInterface;
        this.menuPaintableInterface = menuPaintableInterface;
        return this;
    }
    

    function paint_1(graphics) {
        this.menuPaintableInterface.paint_1(graphics);
        this.ownershipPaintableInterface.paint_1(graphics);
    }
    

    function getOwnershipPaintableInterface_0() {
        return this.ownershipPaintableInterface;
    }
    

    function getMenuPaintableInterface_0() {
        return this.menuPaintableInterface;
    }
}


