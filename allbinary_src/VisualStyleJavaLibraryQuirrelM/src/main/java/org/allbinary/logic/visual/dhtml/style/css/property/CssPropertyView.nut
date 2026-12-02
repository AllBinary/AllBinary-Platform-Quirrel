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
// package org.allbinary.logic.visual.dhtml.style.css.property

::CssPropertyView <- class(::JObject) {
    static jclassname = "CssPropertyView";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property";
    static jinterfaces = " DomNodeInterface ";
    commonStrings = null;
    cssProperty = null;

    function initFields_CssPropertyView() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_CssPropertyView_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyView();
        this.cssProperty = ::CssProperty().jinit_CssProperty_1(name);
        return this;
    }
    

    // Quirrel: jinit_CssPropertyView_1 (node) left out: Java overloads with the same arity and the same body as the jinit_CssPropertyView_1 above (Quirrel rejects a duplicate class member)
    

    function jinit_CssPropertyView_1(cssProperty) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyView();
        this.cssProperty = cssProperty;
        return this;
    }
    

    function getProperty_0() {
        return this.cssProperty;
    }
    

    function toXmlNode_1(document) {
        return this.cssProperty.toXmlNode_1(document);
    }
}


