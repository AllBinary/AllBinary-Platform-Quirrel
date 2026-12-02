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

::UsernameValidator <- class(::TextFieldItemValidator) {
    static jclassname = "UsernameValidator";
    static jpackage = "org.allbinary.graphics.form.item.validation";
    static jinterfaces = " ";

    function initFields_UsernameValidator() {
    }
    

    function jinit_UsernameValidator_4(textFieldItem, min, max, allowOnEmpty) {
        ::TextFieldItemValidator.jinit_TextFieldItemValidator_4.call(this, textFieldItem, min, max, allowOnEmpty);
        this.initFields_UsernameValidator();
        return this;
    }
}


