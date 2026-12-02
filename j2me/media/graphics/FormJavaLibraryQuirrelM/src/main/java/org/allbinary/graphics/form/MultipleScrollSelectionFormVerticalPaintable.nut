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

::MultipleScrollSelectionFormVerticalPaintable <- class(::ItemIndexPaintable) {
    static jclassname = "MultipleScrollSelectionFormVerticalPaintable";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    multipleScrollSelectionForm = null;

    function initFields_MultipleScrollSelectionFormVerticalPaintable() {
        ;
    }
    

    function jinit_MultipleScrollSelectionFormVerticalPaintable_1(multipleScrollSelectionForm) {
        ::ItemIndexPaintable.jinit_ItemIndexPaintable_0.call(this);
        this.initFields_MultipleScrollSelectionFormVerticalPaintable();
        this.multipleScrollSelectionForm = multipleScrollSelectionForm;
        return this;
    }
    

    function paint_5(graphics, index, item, dx, dy) {
        return this.multipleScrollSelectionForm.paintVertical_5(graphics, index, item, dx, dy);
    }
}


