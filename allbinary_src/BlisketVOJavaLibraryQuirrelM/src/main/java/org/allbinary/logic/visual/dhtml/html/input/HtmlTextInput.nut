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
// package org.allbinary.logic.visual.dhtml.html.input

::HtmlTextInput <- class(::HtmlLengthInput) {
    static jclassname = "HtmlTextInput";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";

    function initFields_HtmlTextInput() {
    }
    

    function jinit_HtmlTextInput_4(before, name, value, after) {
        ::HtmlLengthInput.jinit_HtmlLengthInput_5.call(this, before, ::HtmlInputData.getInstance_0().TEXT, name, value, after);
        this.initFields_HtmlTextInput();
        this.setSize_1(19);
        this.setMaxLength_1(60);
        return this;
    }
}


