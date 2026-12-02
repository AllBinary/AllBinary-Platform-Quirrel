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
// package org.allbinary.logic.visual.dhtml.html

::HtmlForm <- class(::JObject) {
    static jclassname = "HtmlForm";
    static jpackage = "org.allbinary.logic.visual.dhtml.html";
    static jinterfaces = " ";
    FORMBEGIN = null;
    END = null;
    FORMEND = null;
    ACTION = null;
    GET = null;
    POST = null;
    METHODS = null;
    METHOD = null;
    method = null;
    action = null;
    inputs = null;

    function initFields_HtmlForm() {
        this.FORMBEGIN = "<form ";
        this.END = ">";
        this.FORMEND = "</form>";
        this.ACTION = "ACTION=\"";
        this.GET = "GET\"";
        this.POST = "POST\"";
        this.METHODS = [this.GET, this.POST];
        this.METHOD = "METHOD=\"";
        this.method = null;
        ;
        ;
    }
    

    function jinit_HtmlForm_1(action) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlForm();
        this.action = action;
        this.inputs = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function setPost_0() {
        this.method = this.POST;
    }
    

    function setGet_0() {
        this.method = this.GET;
    }
    

    function addInput_1(htmlInput) {
        this.inputs.add_1(htmlInput);
    }
    

    function addTable_1(htmlTable) {
        this.inputs.add_1(htmlTable);
    }
    

    function toString_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local result = stringUtil.EMPTY_STRING;
        local inputArray = this.inputs.toArray_0();
        local inputSize = inputArray.len();
        result = this.FORMBEGIN;
        result = (result + ::jstr(this.METHOD));
        result = (result + ::jstr(this.method));
        result = (result + ::jstr("\" "));
        result = (result + ::jstr(this.ACTION));
        result = (result + ::jstr(this.action));
        result = (result + ::jstr("\" "));
        result = (result + ::jstr(this.END));
        for (local i = 0; (i < inputSize); i++) {
            result = (result + ::jstr(::jcall(inputArray[i], "toString_0")));
            result = (result + ::jstr(" "));
        }
        result = (result + ::jstr(this.FORMEND));
        return result;
    }
}


