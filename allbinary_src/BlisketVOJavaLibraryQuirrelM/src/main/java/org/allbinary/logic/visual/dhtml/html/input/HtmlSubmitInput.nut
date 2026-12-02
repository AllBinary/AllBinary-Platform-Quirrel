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

::HtmlSubmitInput <- class(::HtmlValueInput) {
    static jclassname = "HtmlSubmitInput";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";

    function initFields_HtmlSubmitInput() {
    }
    

    function jinit_HtmlSubmitInput_4(before, name, value, after) {
        ::HtmlValueInput.jinit_HtmlValueInput_5.call(this, before, ::HtmlInputData.getInstance_0().SUBMIT, name, value, after);
        this.initFields_HtmlSubmitInput();
        return this;
    }
}


