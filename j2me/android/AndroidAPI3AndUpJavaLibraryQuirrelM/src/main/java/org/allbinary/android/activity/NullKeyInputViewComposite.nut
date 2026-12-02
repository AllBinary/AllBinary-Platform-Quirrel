/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.android.activity

::NullKeyInputViewComposite <- class(::JObject) {
    static jclassname = "NullKeyInputViewComposite";
    static jpackage = "org.allbinary.android.activity";
    static jinterfaces = " KeyInputViewCompositeInterface ";

    function initFields_NullKeyInputViewComposite() {
    }

    function jinit_NullKeyInputViewComposite_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullKeyInputViewComposite();
        return this;
    }
    function staticGet_NULL_KEY_INPUT_VIEW_COMPOSITE() {
        if (!("NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITE" in ::jstatic)) {
            ::jstatic["NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITE"] <- null;
            ::jstatic["NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITE"] <- ::NullKeyInputViewComposite().jinit_NullKeyInputViewComposite_0();
        }
        return ::jstatic["NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITE"];
    }
    function staticSet_NULL_KEY_INPUT_VIEW_COMPOSITE(value) {
        ::jstatic["NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITE"] <- value;
        return value;
    };
    

    function setKeyInputView_1(keyInputView) {
    }
    

    function getRootView_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getView_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function runOnUiThread_1(action) {
    }
}


