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
// package org.allbinary.game.paint.help

::UpdateMyFontProperties <- class(::JObject) {
    static jclassname = "UpdateMyFontProperties";
    static jpackage = "org.allbinary.game.paint.help";
    static jinterfaces = " ";
    actionStringArray = null;
    keymappingBeginWidthArray = null;
    actionStringDeltaXArray = null;
    inputDeltaXArray = null;
    sepArray = null;
    sepWidthArray = null;
    charHeight = 0;

    function initFields_UpdateMyFontProperties() {
        this.actionStringArray = ::StringUtil.getInstance_0().getArrayInstance_0();
        this.keymappingBeginWidthArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY;
        this.actionStringDeltaXArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY;
        this.inputDeltaXArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY;
        this.sepArray = ::StringUtil.getInstance_0().ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
        this.sepWidthArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY;
        this.charHeight = 0;
    }

    function jinit_UpdateMyFontProperties_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UpdateMyFontProperties();
        return this;
    }
}


