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

::NullProgressActivity <- class(::JObject) {
    static jclassname = "NullProgressActivity";
    static jpackage = "org.allbinary.android.activity";
    static jinterfaces = " ProgressActivityInterface ";
    static jclinitstate = [0, "NullProgressActivity"];

    function initFields_NullProgressActivity() {
    }

    function jinit_NullProgressActivity_0() {
        if (::NullProgressActivity.jclinitstate[0] != 3) ::jclinit(::NullProgressActivity);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullProgressActivity();
        return this;
    }
    function staticGet_NULL_PROGRESS_ACTIVITY() {
        if (::NullProgressActivity.jclinitstate[0] != 3) {
            ::jclinit(::NullProgressActivity);
            if (!("NullProgressActivity.NULL_PROGRESS_ACTIVITY" in ::jstatic)) {
                ::jstatic["NullProgressActivity.NULL_PROGRESS_ACTIVITY"] <- null;
                ::jstatic["NullProgressActivity.NULL_PROGRESS_ACTIVITY"] <- ::NullProgressActivity().jinit_NullProgressActivity_0();
            }
        }
        return ::jstatic["NullProgressActivity.NULL_PROGRESS_ACTIVITY"];
    }
    function staticSet_NULL_PROGRESS_ACTIVITY(value) {
        if (::NullProgressActivity.jclinitstate[0] != 3) ::jclinit(::NullProgressActivity);
        ::jstatic["NullProgressActivity.NULL_PROGRESS_ACTIVITY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullProgressActivity, ["NULL_PROGRESS_ACTIVITY"]);
    }
    

    function runOnUiThread_1(action) {
    }
    

    function onDismissTitleProgressBar_0() {
    }
    

    function onShowTitleProgressBar_2(value, indeterminate) {
    }
    

    function onTitleProgressBarSetProgress_1(value) {
    }
}


