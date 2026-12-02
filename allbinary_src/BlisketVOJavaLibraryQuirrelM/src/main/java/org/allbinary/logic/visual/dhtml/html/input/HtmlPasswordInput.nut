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

::HtmlPasswordInput <- class(::HtmlLengthInput) {
    static jclassname = "HtmlPasswordInput";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";

    function initFields_HtmlPasswordInput() {
    }
    

    function jinit_HtmlPasswordInput_4(before, name, value, after) {
        ::HtmlLengthInput.jinit_HtmlLengthInput_5.call(this, before, ::HtmlInputData.getInstance_0().PASSWORD, name, value, after);
        this.initFields_HtmlPasswordInput();
        this.setSize_1(32);
        this.setMaxLength_1(128);
        return this;
    }
}


