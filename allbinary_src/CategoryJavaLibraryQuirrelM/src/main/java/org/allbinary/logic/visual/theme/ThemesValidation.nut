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
// package org.allbinary.logic.visual.theme

::ThemesValidation <- class(::Validation) {
    static jclassname = "ThemesValidation";
    static jpackage = "org.allbinary.logic.visual.theme";
    static jinterfaces = " DomNodeInterface ";
    themeVector = null;

    function initFields_ThemesValidation() {
        ;
    }
    

    function jinit_ThemesValidation_0() {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_ThemesValidation();
        this.themeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    // jquirrel overload: Node
    function jinit_ThemesValidation_1(node) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_ThemesValidation();
        return this;
    }
    

    // jquirrel overload: HashMap
    // Quirrel: jinit_ThemesValidation_1 (hashMap) left out: Java overloads with the same arity and the same body as the jinit_ThemesValidation_1 above (Quirrel rejects a duplicate class member)
    

    function isValid_0() {
        return true;
    }
    

    function validationInfo_0() {
        return null;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::ThemesData.getInstance_0().NAME);
        local size = this.themeVector.size_0();
        for (local i = 0; (i < size); i++) {
            local themeDomNodeInterface = this.themeVector.get_1(i);
            node.appendChild_1(themeDomNodeInterface.toXmlNode_1(document));
        }
        return node;
    }
}


