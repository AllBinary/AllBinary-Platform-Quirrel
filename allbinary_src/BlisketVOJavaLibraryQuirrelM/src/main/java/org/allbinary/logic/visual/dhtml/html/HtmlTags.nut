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

::HtmlTags <- class(::JObject) {
    static jclassname = "HtmlTags";
    static jpackage = "org.allbinary.logic.visual.dhtml.html";
    static jinterfaces = " ";
    htmlTagVector = null;

    function initFields_HtmlTags() {
        ;
    }
    

    function jinit_HtmlTags_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlTags();
        this.htmlTagVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function get_1(index) {
        return this.htmlTagVector.get_1(index);
    }
    

    function add_1(htmlTag) {
        this.htmlTagVector.add_1(htmlTag);
    }
    

    function size_0() {
        return this.htmlTagVector.size_0();
    }
}


