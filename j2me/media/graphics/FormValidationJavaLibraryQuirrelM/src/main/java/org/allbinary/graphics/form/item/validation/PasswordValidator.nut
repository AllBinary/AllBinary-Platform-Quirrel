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
// package org.allbinary.graphics.form.item.validation

::PasswordValidator <- class(::TextFieldItemValidator) {
    static jclassname = "PasswordValidator";
    static jpackage = "org.allbinary.graphics.form.item.validation";
    static jinterfaces = " ";

    function initFields_PasswordValidator() {
    }
    

    function jinit_PasswordValidator_4(textFieldItem, min, max, allowOnEmpty) {
        ::TextFieldItemValidator.jinit_TextFieldItemValidator_4.call(this, textFieldItem, min, max, allowOnEmpty);
        this.initFields_PasswordValidator();
        return this;
    }
}


