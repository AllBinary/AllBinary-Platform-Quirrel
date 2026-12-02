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
// package org.allbinary.graphics.form.item

::CommandTextItem <- class(::ABTextItem) {
    static jclassname = "CommandTextItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    command = null;

    function initFields_CommandTextItem() {
        ;
    }
    

    function jinit_CommandTextItem_5(command, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        ::ABTextItem.jinit_ABTextItem_5.call(this, command.getLabel_0(), layout, altText, backgroundBasicColor, foregroundBasicColor);
        this.initFields_CommandTextItem();
        this.command = command;
        return this;
    }
    

    function isFocusable_0() {
        return true;
    }
    

    function getCommand_0() {
        return this.command;
    }
}


