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
// package org.allbinary.graphics.font

::MyFontProcessor <- class(::JObject) {
    static jclassname = "MyFontProcessor";
    static jpackage = "org.allbinary.graphics.font";
    static jinterfaces = " ";

    function initFields_MyFontProcessor() {
    }

    function jinit_MyFontProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyFontProcessor();
        return this;
    }
    function staticGet_instance() {
        if (!("MyFontProcessor.instance" in ::jstatic)) {
            ::jstatic["MyFontProcessor.instance"] <- null;
            ::jstatic["MyFontProcessor.instance"] <- ::MyFontProcessor().jinit_MyFontProcessor_0();
        }
        return ::jstatic["MyFontProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["MyFontProcessor.instance"] <- value;
        return value;
    };
    

    function defaultCharWidth_1(font) {
        return font.charWidth_1('C');
    }
    

    function defaultStringWidth_2(font, size) {
        return (::MyFontProcessor.defaultCharWidth_1(font) * size);
    }
    

    function getInstance_0() {
        return ::MyFontProcessor.staticGet_instance();
    }
    

    function process_1(graphics) {
    }
}


