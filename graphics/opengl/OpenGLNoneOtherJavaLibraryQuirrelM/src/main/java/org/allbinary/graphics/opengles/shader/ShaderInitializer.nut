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

::ShaderInitializer <- class(::JObject) {
    static jclassname = "ShaderInitializer";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    commonStrings = null;

    function initFields_ShaderInitializer() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_ShaderInitializer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShaderInitializer();
        return this;
    }
    function staticGet_instance() {
        if (!("ShaderInitializer.instance" in ::jstatic)) {
            ::jstatic["ShaderInitializer.instance"] <- null;
            ::jstatic["ShaderInitializer.instance"] <- ::ShaderInitializer().jinit_ShaderInitializer_0();
        }
        return ::jstatic["ShaderInitializer.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ShaderInitializer.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ShaderInitializer.staticGet_instance();
    }
    

    function init_3(gl, shader, attributeArray) {
        return ::jint(-1);
    }
}


