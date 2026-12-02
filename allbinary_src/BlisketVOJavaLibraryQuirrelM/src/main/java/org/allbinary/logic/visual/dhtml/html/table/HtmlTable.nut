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
// package org.allbinary.logic.visual.dhtml.html.table

::HtmlTable <- class(::HtmlTag) {
    static jclassname = "HtmlTable";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.table";
    static jinterfaces = " ";
    END = null;
    START = null;
    ENDTAG = null;
    CLASS = null;
    DIRECTION = null;
    ID = null;
    LANG = null;
    UNITS = null;
    BORDER = null;
    CELLPADDING = null;
    CELLSPACING = null;
    COLS = null;
    FLOAT = null;
    FRAME = null;
    RULES = null;
    STYLE = null;
    BORDERCOLLAPSE = null;
    numberOfColumns = 0;
    before = null;
    border = null;
    cellpadding = null;
    cellspacing = null;
    style = null;
    name = null;
    after = null;
    htmlRowsVector = null;

    function initFields_HtmlTable() {
        this.END = ">";
        this.START = "<table ";
        this.ENDTAG = "</table>";
        this.CLASS = "class";
        this.DIRECTION = "dir";
        this.ID = "id";
        this.LANG = "lang";
        this.UNITS = "units";
        this.BORDER = "border";
        this.CELLPADDING = "cellpadding";
        this.CELLSPACING = "cellspacing";
        this.COLS = "cols";
        this.FLOAT = "float";
        this.FRAME = "frame";
        this.RULES = "rules";
        this.STYLE = "style";
        this.BORDERCOLLAPSE = "border-collapse: collapse";
        this.numberOfColumns = 0;
        ;
        this.border = null;
        ;
        ;
        this.style = null;
        this.name = null;
        ;
        ;
    }
    

    function jinit_HtmlTable_4(before, cellpadding, cellspacing, after) {
        ::HtmlTag.jinit_HtmlTag_0.call(this);
        this.initFields_HtmlTable();
        this.before = before;
        this.cellpadding = cellpadding;
        this.cellspacing = cellspacing;
        this.after = after;
        this.htmlRowsVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.addAttribute_2(this.BORDER, ::CommonPhoneStrings.getInstance_0().ZERO);
        this.addAttribute_2(this.CELLPADDING, this.cellpadding);
        this.addAttribute_2(this.CELLSPACING, this.cellspacing);
        this.addAttribute_2(this.STYLE, this.BORDERCOLLAPSE);
        return this;
    }
    

    function addRow_1(htmlRow) {
        if ((this.numberOfColumns < htmlRow.getNumberOfColumns_0())) {
            this.numberOfColumns = htmlRow.getNumberOfColumns_0();
        }
        this.htmlRowsVector.add_1(htmlRow);
    }
    

    function toString_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local result = stringUtil.EMPTY_STRING;
        local attributeKeys = this.otherAttributes.keySet_0().toArray_0();
        result = this.before;
        result = (result + ::jstr(this.START));
        result = (result + ::jstr(" "));
        for (local i = 0; (i < attributeKeys.len()); i++) {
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
        local size = this.htmlRowsVector.size_0();
        for (local i = 0; (i < size); i++) {
            result = (result + ::jstr(::jcall(this.htmlRowsVector.get_1(i), "toString_0")));
            result = (result + ::jstr(" "));
        }
        result = (result + ::jstr(this.ENDTAG));
        result = (result + ::jstr(this.after));
        return result;
    }
}


