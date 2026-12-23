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

::HtmlRow <- class(::HtmlTag) {
    static jclassname = "HtmlRow";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.table";
    static jinterfaces = " ";
    END = null;
    START = null;
    ENDTAG = null;
    numberOfColumns = 0;
    before = null;
    after = null;
    htmlCellsVector = null;

    function initFields_HtmlRow() {
        this.END = ">";
        this.START = "<tr ";
        this.ENDTAG = "</tr>";
        this.numberOfColumns = 0;
        ;
        ;
        ;
    }
    

    function jinit_HtmlRow_2(before, after) {
        ::HtmlTag.jinit_HtmlTag_0.call(this);
        this.initFields_HtmlRow();
        this.before = ::jnewstring(before);
        this.after = ::jnewstring(after);
        this.htmlCellsVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function addCell_1(htmlCell) {
        this.htmlCellsVector.add_1(htmlCell);
        this.numberOfColumns += (this.numberOfColumns != 2147483647 ? 1 : -4294967295);
    }
    

    function getNumberOfColumns_0() {
        return this.numberOfColumns;
    }
    

    function toString_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local result = stringUtil.EMPTY_STRING;
        local attributeKeys = this.otherAttributes.keySet_0().toArray_0();
        local attributeSize = attributeKeys.len();
        local cellSize = this.htmlCellsVector.size_0();
        result = this.before;
        result = (result + ::jstr(this.START));
        result = (result + ::jstr(" "));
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
        for (local i = 0; (i < cellSize); i++) {
            result = (result + ::jstr(::jcall(this.htmlCellsVector.get_1(i), "toString_0")));
            result = (result + ::jstr(" "));
        }
        result = (result + ::jstr(this.ENDTAG));
        result = (result + ::jstr(this.after));
        return result;
    }
}


