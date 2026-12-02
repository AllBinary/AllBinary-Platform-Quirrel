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

::FormPaintable <- class(::Paintable) {
    static jclassname = "FormPaintable";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    form = null;

    function initFields_FormPaintable() {
        ;
    }
    

    function jinit_FormPaintable_1(form) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_FormPaintable();
        this.form = form;
        return this;
    }
    

    function paint_1(graphics) {
        this.form.paint_1(graphics);
    }
    

    function getForm_0() {
        return this.form;
    }
}


