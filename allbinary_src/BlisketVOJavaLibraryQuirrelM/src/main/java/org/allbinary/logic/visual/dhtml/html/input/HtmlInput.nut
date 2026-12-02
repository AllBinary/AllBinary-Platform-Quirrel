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

::HtmlInput <- class(::HtmlTag) {
    static jclassname = "HtmlInput";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.input";
    static jinterfaces = " ";
    END = null;
    STARTINPUT = null;
    ENDINPUT = null;
    TYPE = null;
    NAME = null;
    before = null;
    type_ = null;
    name = null;
    after = null;

    function initFields_HtmlInput() {
        this.END = ">";
        this.STARTINPUT = "<INPUT ";
        this.ENDINPUT = "</INPUT>";
        this.TYPE = "TYPE=\"";
        this.NAME = "NAME=\"";
        ;
        ;
        ;
        ;
    }
    

    function jinit_HtmlInput_4(before, type_, name, after) {
        ::HtmlTag.jinit_HtmlTag_0.call(this);
        this.initFields_HtmlInput();
        this.before = before;
        this.type_ = type_;
        this.name = name;
        this.after = after;
        return this;
    }
    

    function toString_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local result = stringUtil.EMPTY_STRING;
        local attributeKeys = this.otherAttributes.keySet_0().toArray_0();
        local attributeSize = attributeKeys.len();
        result = this.before;
        result = (result + ::jstr(this.STARTINPUT));
        result = (result + ::jstr(this.TYPE));
        result = (result + ::jstr(this.type_));
        result = (result + ::jstr("\" "));
        result = (result + ::jstr(this.NAME));
        result = (result + ::jstr(this.name));
        result = (result + ::jstr("\" "));
        for (local i = 0; (i < attributeSize); i++) {
            local key = attributeKeys[i];
            local value = this.otherAttributes.get_1(key);
            if (((value != null) && (::jcall(value, "compareTo_1", stringUtil.EMPTY_STRING) != 0))) {
                result = (result + ::jstr(key));
                result = (result + ::jstr("=\""));
                result = (result + ::jstr(value));
                result = (result + ::jstr("\" "));
            }
        }
        result = (result + ::jstr(this.END));
        result = (result + ::jstr(this.ENDINPUT));
        result = (result + ::jstr(this.after));
        return result;
    }
}


