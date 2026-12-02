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
// package org.allbinary.logic.visual.dhtml.html.select

::HtmlSelect <- class(::HtmlTag) {
    static jclassname = "HtmlSelect";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.select";
    static jinterfaces = " ";
    END = null;
    STARTSELECT = null;
    ENDSELECT = null;
    SIZE = null;
    NAME = null;
    STARTOPTION = null;
    SELETED = null;
    ENDOPTION = null;
    before = null;
    name = null;
    after = null;
    size = null;
    selected = null;
    options = null;
    multiple = null;
    isMultipleSelect = false;

    function initFields_HtmlSelect() {
        this.END = ">";
        this.STARTSELECT = "<SELECT ";
        this.ENDSELECT = "</SELECT>";
        this.SIZE = "SIZE=\"";
        this.NAME = "NAME=\"";
        this.STARTOPTION = "<OPTION";
        this.SELETED = "SELECTED";
        this.ENDOPTION = "</OPTION>";
        ;
        ;
        ;
        ;
        this.selected = null;
        ;
        this.multiple = "multiple";
        this.isMultipleSelect = false;
    }
    

    function jinit_HtmlSelect_4(before, size, name, after) {
        ::HtmlTag.jinit_HtmlTag_0.call(this);
        this.initFields_HtmlSelect();
        this.before = before;
        this.size = size;
        this.name = name;
        this.after = after;
        this.options = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function addOption_1(key) {
        this.options.add_1(key);
    }
    

    function addOptions_1(fileName) {
        try {
            local lineReader = ::LineReader().jinit_LineReader_1(fileName);
            while (lineReader.hasNext_0()) {
                local option = lineReader.next_0();
                this.addOption_1(option);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.addOption_1("Error");
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setSelected_1(selected) {
        this.selected = selected;
    }
    

    function isMultiple_0() {
        return this.isMultipleSelect;
    }
    

    function setMultiple_1(value) {
        this.isMultipleSelect = value;
    }
    

    function getOptions_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local result = stringUtil.EMPTY_STRING;
        local optionsArray = this.options.toArray_0();
        local optionsSize = optionsArray.len();
        for (local i = 0; (i < optionsSize); i++) {
            local value = optionsArray[i];
            if (((value != null) && (::jcall(value, "compareTo_1", stringUtil.EMPTY_STRING) != 0))) {
                result = (result + ::jstr(this.STARTOPTION));
                result = (result + ::jstr(this.END));
                result = (result + ::jstr(value));
                result = (result + ::jstr(this.ENDOPTION));
            }
        }
        return result;
    }
    

    function toString_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local result = stringUtil.EMPTY_STRING;
        local attributeKeys = this.otherAttributes.keySet_0().toArray_0();
        local attributeSize = attributeKeys.len();
        result = this.before;
        result = (result + ::jstr(this.STARTSELECT));
        result = (result + ::jstr(this.NAME));
        result = (result + ::jstr(this.name));
        result = (result + ::jstr("\" "));
        result = (result + ::jstr(this.SIZE));
        result = (result + ::jstr(this.size));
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
        if (this.isMultiple_0()) {
            result = (result + ::jstr(((" " + this.multiple) + " ")));
        }
        result = (result + ::jstr(this.END));
        result = (result + ::jstr(this.getOptions_0()));
        result = (result + ::jstr(this.ENDSELECT));
        result = (result + ::jstr(this.after));
        return result;
    }
}


