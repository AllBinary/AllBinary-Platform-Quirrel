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

::ShaderManagerFactory <- class(::JObject) {
    static jclassname = "ShaderManagerFactory";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";

    function initFields_ShaderManagerFactory() {
    }

    function jinit_ShaderManagerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShaderManagerFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("ShaderManagerFactory.instance" in ::jstatic)) {
            ::jstatic["ShaderManagerFactory.instance"] <- null;
            ::jstatic["ShaderManagerFactory.instance"] <- ::ShaderManagerFactory().jinit_ShaderManagerFactory_0();
        }
        return ::jstatic["ShaderManagerFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ShaderManagerFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ShaderManagerFactory.staticGet_instance();
    }
    

    function create_0() {
        return ::ShaderManager.getInstance_0();
    }
}


