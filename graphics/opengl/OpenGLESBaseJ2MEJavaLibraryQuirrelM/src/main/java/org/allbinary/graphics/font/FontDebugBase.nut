// Generated Code Do Not Modify
// package org.allbinary.graphics.font

//OpenGLESBaseJ2MEJavaLibrary
::FontDebugBase <- class(::JObject) {
    static jclassname = "FontDebugBase";
    static jpackage = "org.allbinary.graphics.font";
    static jinterfaces = " ";
    SET_FONT = null;

    function initFields_FontDebugBase() {
        this.SET_FONT = "setFont";
    }

    function jinit_FontDebugBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FontDebugBase();
        return this;
    }
    function staticGet_instanceBase() {
        if (!("FontDebugBase.instanceBase" in ::jstatic)) {
            ::jstatic["FontDebugBase.instanceBase"] <- null;
            ::jstatic["FontDebugBase.instanceBase"] <- ::FontDebugBase().jinit_FontDebugBase_0();
        }
        return ::jstatic["FontDebugBase.instanceBase"];
    }
    function staticSet_instanceBase(value) {
        ::jstatic["FontDebugBase.instanceBase"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::FontDebugBase.staticGet_instanceBase();
    }
    

    function debugMetrics_4(currentFont, convertedTextSize, displayMetrics, stringBuffer) {
    }
    

    function debugDpi_2(densityDpi, stringBuffer) {
    }
    

    function debugDimension_4(currentFont, convertedTextSize, longestDimensionTotalPixels, stringBuffer) {
    }
}


