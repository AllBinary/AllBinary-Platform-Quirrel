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

::MultipleScrollSelectionFormRectPaintable <- class(::Paintable) {
    static jclassname = "MultipleScrollSelectionFormRectPaintable";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    multipleScrollSelectionForm = null;

    function initFields_MultipleScrollSelectionFormRectPaintable() {
        ;
    }
    

    function jinit_MultipleScrollSelectionFormRectPaintable_1(multipleScrollSelectionForm) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_MultipleScrollSelectionFormRectPaintable();
        this.multipleScrollSelectionForm = multipleScrollSelectionForm;
        return this;
    }
    

    function paint_1(graphics) {
        this.multipleScrollSelectionForm.fillRect_1(graphics);
    }
}


