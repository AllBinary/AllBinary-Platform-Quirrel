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

::MultipleScrollSelectionFormHorizontalPaintable <- class(::ItemIndexPaintable) {
    static jclassname = "MultipleScrollSelectionFormHorizontalPaintable";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    multipleScrollSelectionForm = null;

    function initFields_MultipleScrollSelectionFormHorizontalPaintable() {
        ;
    }
    

    function jinit_MultipleScrollSelectionFormHorizontalPaintable_1(multipleScrollSelectionForm) {
        ::ItemIndexPaintable.jinit_ItemIndexPaintable_0.call(this);
        this.initFields_MultipleScrollSelectionFormHorizontalPaintable();
        this.multipleScrollSelectionForm = multipleScrollSelectionForm;
        return this;
    }
    

    function paint_5(graphics, index, item, dx, dy) {
        return this.multipleScrollSelectionForm.paintHorizontal_5(graphics, index, item, dx, dy);
    }
}


