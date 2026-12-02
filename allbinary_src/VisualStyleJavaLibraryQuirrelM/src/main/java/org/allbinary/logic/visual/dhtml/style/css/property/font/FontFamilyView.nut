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
// package org.allbinary.logic.visual.dhtml.style.css.property.font

::FontFamilyView <- class(::CssPropertyView) {
    static jclassname = "FontFamilyView";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property.font";
    static jinterfaces = " ";

    function initFields_FontFamilyView() {
    }
    

    function jinit_FontFamilyView_0() {
        ::CssPropertyView.jinit_CssPropertyView_1.call(this, ::CssProperty().jinit_CssProperty_1(::FontFamilyData.getInstance_0().VALUE));
        this.initFields_FontFamilyView();
        return this;
    }
    

    function jinit_FontFamilyView_1(node) {
        ::CssPropertyView.jinit_CssPropertyView_1.call(this, ::CssProperty().jinit_CssProperty_1(node));
        this.initFields_FontFamilyView();
        return this;
    }
}


