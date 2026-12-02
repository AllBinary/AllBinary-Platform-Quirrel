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
// package org.allbinary.graphics.form

::LockableFormPaintableFactory <- class(::ItemPaintableFactory) {
    static jclassname = "LockableFormPaintableFactory";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    lockedIndex = 0;

    function initFields_LockableFormPaintableFactory() {
        ;
    }
    

    function jinit_LockableFormPaintableFactory_1(lockedIndex) {
        ::ItemPaintableFactory.jinit_ItemPaintableFactory_0.call(this);
        this.initFields_LockableFormPaintableFactory();
        this.lockedIndex = lockedIndex;
        return this;
    }
    

    function getInstanceItemPaintable_1(paintableForm) {
        return ::LockablePaintable().jinit_LockablePaintable_1(this.lockedIndex);
    }
}


