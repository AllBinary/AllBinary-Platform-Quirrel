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

::HtmlValueInput <- class(::HtmlInput) {
    static jclassname = "HtmlValueInput";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";
    value = null;
    VALUE = null;

    function initFields_HtmlValueInput() {
        ;
        this.VALUE = "VALUE";
    }
    

    function jinit_HtmlValueInput_5(before, type_, name, value, after) {
        ::HtmlInput.jinit_HtmlInput_4.call(this, before, type_, name, after);
        this.initFields_HtmlValueInput();
        local stringUtil = ::StringUtil.getInstance_0();
        this.value = stringUtil.EMPTY_STRING;
        this.addAttribute_2(this.VALUE, value);
        return this;
    }
}


