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

::ScrollSelectionFormTempHorizontalPaintable <- class(::ItemIndexPaintable) {
    static jclassname = "ScrollSelectionFormTempHorizontalPaintable";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    scrollSelectionForm = null;

    function initFields_ScrollSelectionFormTempHorizontalPaintable() {
        ;
    }
    

    function jinit_ScrollSelectionFormTempHorizontalPaintable_1(scrollSelectionForm) {
        ::ItemIndexPaintable.jinit_ItemIndexPaintable_0.call(this);
        this.initFields_ScrollSelectionFormTempHorizontalPaintable();
        this.scrollSelectionForm = scrollSelectionForm;
        return this;
    }
    

    function paint_5(graphics, index, item, dx, dy) {
        return this.scrollSelectionForm.paintItemTempHorizontal_5(graphics, index, item, dx, dy);
    }
}


