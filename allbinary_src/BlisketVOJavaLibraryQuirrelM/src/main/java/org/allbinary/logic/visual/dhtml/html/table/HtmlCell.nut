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

::HtmlCell <- class(::HtmlTag) {
    static jclassname = "HtmlCell";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.table";
    static jinterfaces = " ";
    END = null;
    START = null;
    ENDTAG = null;
    HEIGHT = null;
    WIDTH = null;
    height = null;
    width = null;
    before = null;
    body = null;
    after = null;

    function initFields_HtmlCell() {
        this.END = ">";
        this.START = "<td ";
        this.ENDTAG = "</td>";
        this.HEIGHT = "height";
        this.WIDTH = "width";
        ;
        ;
        ;
        this.body = null;
        ;
    }
    

    function jinit_HtmlCell_4(before, width, height, after) {
        ::HtmlTag.jinit_HtmlTag_0.call(this);
        this.initFields_HtmlCell();
        this.before = ::jnewstring(before);
        this.after = ::jnewstring(after);
        this.height = ::jnewstring(height);
        this.width = ::jnewstring(width);
        this.addAttribute_2(this.HEIGHT, this.height);
        this.addAttribute_2(this.WIDTH, this.width);
        return this;
    }
    

    function addText_1(body) {
        this.body = body;
    }
    

    function toString_0() {
        local stringUtil = ::StringUtil.getInstance_0();
        local result = stringUtil.EMPTY_STRING;
        local attributeKeys = this.otherAttributes.keySet_0().toArray_0();
        local attributeSize = attributeKeys.len();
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
        result = (result + ::jstr(this.body));
        result = (result + ::jstr(this.ENDTAG));
        result = (result + ::jstr(this.after));
        return result;
    }
}


