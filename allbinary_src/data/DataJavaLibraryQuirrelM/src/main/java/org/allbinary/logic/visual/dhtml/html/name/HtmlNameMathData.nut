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
// package org.allbinary.logic.visual.dhtml.html.name

::HtmlNameMathData <- class(::JObject) {
    static jclassname = "HtmlNameMathData";
    static jpackage = "org.allbinary.logic.visual.dhtml.html.name";
    static jinterfaces = " ";
    EQUALS = null;
    PLUS = null;
    MINUS = null;
    DIVIDE = null;
    MULTIPLY = null;

    function initFields_HtmlNameMathData() {
        this.EQUALS = "_EQUALS_";
        this.PLUS = "_PLUS_";
        this.MINUS = "_MINUS_";
        this.DIVIDE = "_DIVIDE_";
        this.MULTIPLY = "_MULTIPLY_";
    }
    function staticGet_instance() {
        if (!("HtmlNameMathData.instance" in ::jstatic)) {
            ::jstatic["HtmlNameMathData.instance"] <- null;
            ::jstatic["HtmlNameMathData.instance"] <- ::HtmlNameMathData().jinit_HtmlNameMathData_0();
        }
        return ::jstatic["HtmlNameMathData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["HtmlNameMathData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::HtmlNameMathData.staticGet_instance();
    }
    

    function jinit_HtmlNameMathData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HtmlNameMathData();
        return this;
    }
}


