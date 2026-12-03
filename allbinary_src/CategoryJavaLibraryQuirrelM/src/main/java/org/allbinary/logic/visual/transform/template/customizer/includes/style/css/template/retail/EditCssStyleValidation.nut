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
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

::EditCssStyleValidation <- class(::CssStyleValidation) {
    static jclassname = "EditCssStyleValidation";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail";
    static jinterfaces = " ValidationInterface DomNodeInterface ";

    function initFields_EditCssStyleValidation() {
    }
    

    function jinit_EditCssStyleValidation_0() {
        ::CssStyleValidation.jinit_CssStyleValidation_0.call(this);
        this.initFields_EditCssStyleValidation();
        return this;
    }
    

    // jquirrel overload: Document
    function jinit_EditCssStyleValidation_1(document) {
        ::CssStyleValidation.jinit_CssStyleValidation_1.call(this, document);
        this.initFields_EditCssStyleValidation();
        return this;
    }
    

    // jquirrel overload: HashMap
    // Quirrel: jinit_EditCssStyleValidation_1 (hashMap) left out: Java overloads with the same arity and the same body as the jinit_EditCssStyleValidation_1 above (Quirrel rejects a duplicate class member)
    

    function isValid_0() {
        return ::CssStyleValidation.isValid_0.call(this);
    }
    

    function validationInfo_0() {
        return ::CssStyleValidation.validationInfo_0.call(this);
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::StylesData.getInstance_0().NAME);
        local styleNode = document.createElement_1(::StyleData.getInstance_0().NAME);
        node.appendChild_1(styleNode);
        styleNode.appendChild_1(::ColorsView().jinit_ColorsView_0().toXmlNode_1(document));
        local size = this.cssStyleElementVector.size_0();
        for (local i = 0; (i < size); i++) {
            local styleDomNodeInterface = this.cssStyleElementVector.get_1(i);
            styleNode.appendChild_1(styleDomNodeInterface.toXmlNode_1(document));
        }
        return node;
    }
}


