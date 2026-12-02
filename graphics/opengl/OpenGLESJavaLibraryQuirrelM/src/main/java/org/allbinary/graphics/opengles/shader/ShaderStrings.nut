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
// package org.allbinary.graphics.opengles.shader

::ShaderStrings <- class(::JObject) {
    static jclassname = "ShaderStrings";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    NO_PROGRAM_HANDLE = null;
    UNIFORM_BLOCK_HANDLE = null;
    UNIFORM_HANDLE = null;
    UNIFORM_ATTRIBUTE_HANDLE = null;

    function initFields_ShaderStrings() {
        this.NO_PROGRAM_HANDLE = "No program handle";
        this.UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: ";
        this.UNIFORM_HANDLE = "Uniform Handle: ";
        this.UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: ";
    }

    function jinit_ShaderStrings_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShaderStrings();
        return this;
    }
    function staticGet_instance() {
        if (!("ShaderStrings.instance" in ::jstatic)) {
            ::jstatic["ShaderStrings.instance"] <- null;
            ::jstatic["ShaderStrings.instance"] <- ::ShaderStrings().jinit_ShaderStrings_0();
        }
        return ::jstatic["ShaderStrings.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ShaderStrings.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ShaderStrings.staticGet_instance();
    }
}


