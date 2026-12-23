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
    

    // jquirrel overload: String
    function jinit_CssPropertyView_1_jo1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyView();
        this.cssProperty = ::CssProperty().jinit_CssProperty_1(name);
        return this;
    }
    

    // jquirrel overload: Node
    // Quirrel: jinit_CssPropertyView_1 (node) left out: Java overloads with the same arity and the same body as the jinit_CssPropertyView_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: CssProperty
    function jinit_CssPropertyView_1_jo2(cssProperty) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyView();
        this.cssProperty = cssProperty;
        return this;
    }

    // Quirrel: Java overloads of jinit_CssPropertyView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_CssPropertyView_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_CssPropertyView_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_CssPropertyView_1_jo1(jarg0);
        return this.jinit_CssPropertyView_1_jo2(jarg0);
    }
    

    function getProperty_0() {
        return this.cssProperty;
    }
    

    function toXmlNode_1(document) {
        return this.cssProperty.toXmlNode_1(document);
    }
}


