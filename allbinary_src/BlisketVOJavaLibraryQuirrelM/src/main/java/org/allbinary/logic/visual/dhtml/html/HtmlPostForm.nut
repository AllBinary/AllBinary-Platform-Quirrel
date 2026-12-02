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
// package org.allbinary.logic.visual.dhtml.html

::HtmlPostForm <- class(::HtmlForm) {
    static jclassname = "HtmlPostForm";
    static jpackage = "org.allbinary.logic.visual.dhtml.html";
    static jinterfaces = " ";

    function initFields_HtmlPostForm() {
    }
    

    function jinit_HtmlPostForm_1(action) {
        ::HtmlForm.jinit_HtmlForm_1.call(this, action);
        this.initFields_HtmlPostForm();
        this.setPost_0();
        return this;
    }
}


