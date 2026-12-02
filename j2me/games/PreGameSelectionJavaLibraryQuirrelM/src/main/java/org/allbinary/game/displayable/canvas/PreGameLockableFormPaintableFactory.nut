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
// package org.allbinary.game.displayable.canvas

::PreGameLockableFormPaintableFactory <- class(::ItemPaintableFactory) {
    static jclassname = "PreGameLockableFormPaintableFactory";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    lockedIndex = 0;

    function initFields_PreGameLockableFormPaintableFactory() {
        ;
    }
    

    function jinit_PreGameLockableFormPaintableFactory_1(lockedIndex) {
        ::ItemPaintableFactory.jinit_ItemPaintableFactory_0.call(this);
        this.initFields_PreGameLockableFormPaintableFactory();
        this.lockedIndex = lockedIndex;
        return this;
    }
    

    function getInstanceItemPaintable_1(paintableForm) {
        return ::PreGameLockablePaintable().jinit_PreGameLockablePaintable_2(paintableForm, this.lockedIndex);
    }
}


