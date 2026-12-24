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

::SimpleShaderInitializer <- class(::ShaderInitializer) {
    static jclassname = "SimpleShaderInitializer";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    static jclinitstate = [0, "SimpleShaderInitializer"];

    function initFields_SimpleShaderInitializer() {
    }

    function jinit_SimpleShaderInitializer_0() {
        if (::SimpleShaderInitializer.jclinitstate[0] != 3) ::jclinit(::SimpleShaderInitializer);
        ::ShaderInitializer.jinit_ShaderInitializer_0.call(this);
        this.initFields_SimpleShaderInitializer();
        return this;
    }
    function staticGet_instanceC() {
        if (::SimpleShaderInitializer.jclinitstate[0] != 3) {
            ::jclinit(::SimpleShaderInitializer);
            if (!("SimpleShaderInitializer.instanceC" in ::jstatic)) {
                ::jstatic["SimpleShaderInitializer.instanceC"] <- null;
                ::jstatic["SimpleShaderInitializer.instanceC"] <- ::SimpleShaderInitializer().jinit_SimpleShaderInitializer_0();
            }
        }
        return ::jstatic["SimpleShaderInitializer.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::SimpleShaderInitializer.jclinitstate[0] != 3) ::jclinit(::SimpleShaderInitializer);
        ::jstatic["SimpleShaderInitializer.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SimpleShaderInitializer, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::SimpleShaderInitializer.staticGet_instanceC();
    }
}


