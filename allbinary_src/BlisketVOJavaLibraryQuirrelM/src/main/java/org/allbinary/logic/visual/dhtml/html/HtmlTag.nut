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

::HtmlTag <- class(::JObject) {
    static jclassname = "HtmlTag";
    static jpackage = "org.allbinary.logic.visual.dhtml.html";
    static jinterfaces = " ";
    otherAttributes = null;

    function initFields_HtmlTag() {
        ;
    }
    

    function jinit_HtmlTag_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlTag();
        this.otherAttributes = ::StdUtil.getInstance_0().createHashMap_0();
        return this;
    }
    

    function addAttribute_2(key, value) {
        this.otherAttributes.put_2(key, value);
    }
}


