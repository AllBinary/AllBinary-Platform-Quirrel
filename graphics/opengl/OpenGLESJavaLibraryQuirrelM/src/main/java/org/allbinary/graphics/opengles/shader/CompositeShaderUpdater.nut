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

::CompositeShaderUpdater <- class(::ShaderUpdater) {
    static jclassname = "CompositeShaderUpdater";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";
    static jclinitstate = [0, "CompositeShaderUpdater"];
    commonSeps = null;
    shaderStrings = null;
    uniformBlockHandleArray = null;
    uniformBlockArray = null;
    uniformHandleArray = null;
    uniformArray = null;
    attributeHandleArray = null;
    attributeArray = null;

    function initFields_CompositeShaderUpdater() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.shaderStrings = ::ShaderStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instanceC() {
        if (::CompositeShaderUpdater.jclinitstate[0] != 3) {
            ::jclinit(::CompositeShaderUpdater);
            if (!("CompositeShaderUpdater.instanceC" in ::jstatic)) {
                ::jstatic["CompositeShaderUpdater.instanceC"] <- null;
                ::jstatic["CompositeShaderUpdater.instanceC"] <- ::CompositeShaderUpdater().jinit_CompositeShaderUpdater_4(::StringUtil.getInstance_0().getArrayInstance_0(), ::StringUtil.getInstance_0().getArrayInstance_0(), ::StringUtil.getInstance_0().getArrayInstance_0(), ::NullUtil.getInstance_0().NULL_INT_ARRAY);
            }
        }
        return ::jstatic["CompositeShaderUpdater.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::CompositeShaderUpdater.jclinitstate[0] != 3) ::jclinit(::CompositeShaderUpdater);
        ::jstatic["CompositeShaderUpdater.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CompositeShaderUpdater, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::CompositeShaderUpdater.staticGet_instanceC();
    }
    

    function jinit_CompositeShaderUpdater_4(uniformBlockArray, uniformArray, attributeArray, attributeHandleArray) {
        if (::CompositeShaderUpdater.jclinitstate[0] != 3) ::jclinit(::CompositeShaderUpdater);
        ::ShaderUpdater.jinit_ShaderUpdater_0.call(this);
        this.initFields_CompositeShaderUpdater();
        this.uniformBlockArray = uniformBlockArray;
        this.uniformBlockHandleArray = ::jnewarray(this.uniformBlockArray.len(), 0);
        this.uniformArray = uniformArray;
        this.uniformHandleArray = ::jnewarray(this.uniformArray.len(), 0);
        this.attributeArray = attributeArray;
        this.attributeHandleArray = attributeHandleArray;
        return this;
    }
    

    function onSurfaceCreated_3(gl, eglConfig, programHandle) {
    }
    

    function onSurfaceDestroyed_1(gl) {
    }
}


