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

::TempHorizontalItemIndexDx <- class(::ItemIndexDx) {
    static jclassname = "TempHorizontalItemIndexDx";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    scrollCurrentSelectionForm = null;

    function initFields_TempHorizontalItemIndexDx() {
        ;
    }
    

    function jinit_TempHorizontalItemIndexDx_1(scrollCurrentSelectionForm) {
        ::ItemIndexDx.jinit_ItemIndexDx_0.call(this);
        this.initFields_TempHorizontalItemIndexDx();
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm;
        return this;
    }
    

    function getDx_4(index, item, dx, dy) {
        return this.scrollCurrentSelectionForm.getXTempHorizontalForm_4(index, item, dx, dy);
    }
}


