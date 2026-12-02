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
// package org.allbinary.android.view

::ViewWrapper <- class(::BaseViewWrapper) {
    static jclassname = "ViewWrapper";
    static jpackage = "org.allbinary.android.view";
    static jinterfaces = " ";
    view = null;

    function initFields_ViewWrapper() {
        ;
    }
    

    function jinit_ViewWrapper_1(view) {
        ::BaseViewWrapper.jinit_BaseViewWrapper_0.call(this);
        this.initFields_ViewWrapper();
        this.view = view;
        return this;
    }
    

    function invalidate_0() {
        this.view.invalidate_0();
    }
    

    function postInvalidate_0() {
        this.view.postInvalidate_0();
    }
}


