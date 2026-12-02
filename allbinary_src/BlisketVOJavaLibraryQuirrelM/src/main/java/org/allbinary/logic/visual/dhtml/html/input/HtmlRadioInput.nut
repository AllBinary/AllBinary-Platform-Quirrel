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

::HtmlRadioInput <- class(::HtmlValueInput) {
    static jclassname = "HtmlRadioInput";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";
    CHECKED = null;

    function initFields_HtmlRadioInput() {
        this.CHECKED = "checked";
    }
    

    function jinit_HtmlRadioInput_4(before, name, value, after) {
        ::HtmlValueInput.jinit_HtmlValueInput_5.call(this, before, ::HtmlInputData.getInstance_0().RADIO, name, value, after);
        this.initFields_HtmlRadioInput();
        return this;
    }
    

    function setSelected_0() {
        ::HtmlValueInput.addAttribute_2.call(this, this.CHECKED, ::BooleanFactory.getInstance_0().TRUE_STRING);
    }
}


