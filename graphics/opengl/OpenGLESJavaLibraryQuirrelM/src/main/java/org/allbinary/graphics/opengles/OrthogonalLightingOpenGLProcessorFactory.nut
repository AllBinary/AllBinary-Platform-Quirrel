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
// package org.allbinary.graphics.opengles

::OrthogonalLightingOpenGLProcessorFactory <- class(::JObject) {
    static jclassname = "OrthogonalLightingOpenGLProcessorFactory";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    sceneLightingOrthogonalModeOpenGLProcessor = null;
    sceneLightsOrthogonalModeOpenGLProcessor = null;

    function initFields_OrthogonalLightingOpenGLProcessorFactory() {
        this.sceneLightingOrthogonalModeOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.sceneLightsOrthogonalModeOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
    }

    function jinit_OrthogonalLightingOpenGLProcessorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrthogonalLightingOpenGLProcessorFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("OrthogonalLightingOpenGLProcessorFactory.instance" in ::jstatic)) {
            ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"] <- null;
            ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"] <- ::OrthogonalLightingOpenGLProcessorFactory().jinit_OrthogonalLightingOpenGLProcessorFactory_0();
        }
        return ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OrthogonalLightingOpenGLProcessorFactory.staticGet_instance();
    }
}


