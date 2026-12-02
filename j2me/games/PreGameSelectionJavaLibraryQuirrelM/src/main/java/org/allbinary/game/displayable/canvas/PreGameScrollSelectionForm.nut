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

::PreGameScrollSelectionForm <- class(::ScrollCurrentSelectionForm) {
    static jclassname = "PreGameScrollSelectionForm";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_PreGameScrollSelectionForm() {
    }
    

    function jinit_PreGameScrollSelectionForm_5(title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor) {
        ::ScrollCurrentSelectionForm.jinit_ScrollCurrentSelectionForm_8.call(this, title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor);
        this.initFields_PreGameScrollSelectionForm();
        return this;
    }
    

    function init_1(rectangle) {
        ::ScrollCurrentSelectionForm.init_2.call(this, rectangle, ::FormTypeFactory.getInstance_0().TEMP_HORIZONTAL_FORM);
    }
}


