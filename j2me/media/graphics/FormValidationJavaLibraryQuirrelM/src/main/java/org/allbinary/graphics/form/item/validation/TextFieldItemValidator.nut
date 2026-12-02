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

::TextFieldItemValidator <- class(::ValidatorBase) {
    static jclassname = "TextFieldItemValidator";
    static jpackage = "org.allbinary.graphics.form.item.validation";
    static jinterfaces = " ";
    textFieldItem = null;
    min = 0;
    max = 0;
    allowOnEmpty = false;

    function initFields_TextFieldItemValidator() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_TextFieldItemValidator_4(textFieldItem, min, max, allowOnEmpty) {
        ::ValidatorBase.jinit_ValidatorBase_0.call(this);
        this.initFields_TextFieldItemValidator();
        this.textFieldItem = textFieldItem;
        this.min = min;
        this.max = max;
        this.allowOnEmpty = allowOnEmpty;
        return this;
    }
    

    function isValid_0() {
        local booleanFactory = ::BooleanFactory.getInstance_0();
        local result = booleanFactory.TRUE;
        local string = this.textFieldItem.getString_0();
        local textLength = ::jcall(string, "length_0");
        if (((((textLength == 0) && this.allowOnEmpty)) || ((textLength > this.min) && (textLength < this.max)))) {
        } else {
            if ((textLength < this.min)) {
                result = booleanFactory.FALSE;
            } else if ((textLength > this.max)) {
                result = booleanFactory.FALSE;
            }
        }
        return result;
    }
    

    function toList_0() {
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local string = this.textFieldItem.getString_0();
        local textLength = ::jcall(string, "length_0");
        if (((textLength > this.min) && (textLength < this.max))) {
        } else {
            local label = this.textFieldItem.getLabel_0();
            local name = ::jcall(label, "substring_2", 0, ::jint(::jcall(label, "length_0") - 2));
            if ((textLength < this.min)) {
                list.add_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(name).append_1(" is to short"), "toString_0"));
            } else if ((textLength > this.max)) {
                list.add_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(name).append_1(" is to long"), "toString_0"));
            }
        }
        return list;
    }
}


