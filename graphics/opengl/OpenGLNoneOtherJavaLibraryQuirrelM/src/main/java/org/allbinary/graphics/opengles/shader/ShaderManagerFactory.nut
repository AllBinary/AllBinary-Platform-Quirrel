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
    static jclinitstate = [0, "ShaderManagerFactory"];

    function initFields_ShaderManagerFactory() {
    }

    function jinit_ShaderManagerFactory_0() {
        if (::ShaderManagerFactory.jclinitstate[0] != 3) ::jclinit(::ShaderManagerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShaderManagerFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ShaderManagerFactory.jclinitstate[0] != 3) {
            ::jclinit(::ShaderManagerFactory);
            if (!("ShaderManagerFactory.instance" in ::jstatic)) {
                ::jstatic["ShaderManagerFactory.instance"] <- null;
                ::jstatic["ShaderManagerFactory.instance"] <- ::ShaderManagerFactory().jinit_ShaderManagerFactory_0();
            }
        }
        return ::jstatic["ShaderManagerFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ShaderManagerFactory.jclinitstate[0] != 3) ::jclinit(::ShaderManagerFactory);
        ::jstatic["ShaderManagerFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ShaderManagerFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ShaderManagerFactory.staticGet_instance();
    }
    

    function create_0() {
        return ::ShaderManager.getInstance_0();
    }
}


