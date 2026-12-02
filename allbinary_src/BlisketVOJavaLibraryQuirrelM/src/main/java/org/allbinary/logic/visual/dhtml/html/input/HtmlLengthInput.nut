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

::HtmlLengthInput <- class(::HtmlValueInput) {
    static jclassname = "HtmlLengthInput";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";
    MAXLENGTH = null;
    SIZE = null;
    length = null;
    size = null;

    function initFields_HtmlLengthInput() {
        this.MAXLENGTH = "MAXLENGTH";
        this.SIZE = "SIZE";
        this.length = null;
        this.size = null;
    }
    

    function jinit_HtmlLengthInput_5(before, type_, name, value, after) {
        ::HtmlValueInput.jinit_HtmlValueInput_5.call(this, before, type_, name, value, after);
        this.initFields_HtmlLengthInput();
        return this;
    }
    

    function setMaxLength_1(length) {
        this.length = ::jnewstring(::jcall(length, "toString_0"));
        this.addAttribute_2(this.MAXLENGTH, this.len());
    }
    

    function setSize_1(size) {
        this.size = ::jnewstring(::jcall(size, "toString_0"));
        this.addAttribute_2(this.MAXLENGTH, this.size);
    }
}


