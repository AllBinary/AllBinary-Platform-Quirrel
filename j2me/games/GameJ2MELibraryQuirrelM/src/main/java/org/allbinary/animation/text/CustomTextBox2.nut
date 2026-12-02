/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.animation.text

::CustomTextBox2 <- class(::CustomTextBox) {
    static jclassname = "CustomTextBox2";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " ";

    function initFields_CustomTextBox2() {
    }
    

    function jinit_CustomTextBox2_8(cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor) {
        ::CustomTextBox.jinit_CustomTextBox_8.call(this, cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor);
        this.initFields_CustomTextBox2();
        this.getTextFieldItem_0().setFocus_1(true);
        return this;
    }
}


