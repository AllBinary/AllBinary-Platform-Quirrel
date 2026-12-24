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
    static jclinitstate = [0, "OrthogonalLightingOpenGLProcessorFactory"];
    sceneLightingOrthogonalModeOpenGLProcessor = null;
    sceneLightsOrthogonalModeOpenGLProcessor = null;

    function initFields_OrthogonalLightingOpenGLProcessorFactory() {
        this.sceneLightingOrthogonalModeOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
        this.sceneLightsOrthogonalModeOpenGLProcessor = ::NullOpenGLProcessorFactory.getInstance_0();
    }

    function jinit_OrthogonalLightingOpenGLProcessorFactory_0() {
        if (::OrthogonalLightingOpenGLProcessorFactory.jclinitstate[0] != 3) ::jclinit(::OrthogonalLightingOpenGLProcessorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrthogonalLightingOpenGLProcessorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::OrthogonalLightingOpenGLProcessorFactory.jclinitstate[0] != 3) {
            ::jclinit(::OrthogonalLightingOpenGLProcessorFactory);
            if (!("OrthogonalLightingOpenGLProcessorFactory.instance" in ::jstatic)) {
                ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"] <- null;
                ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"] <- ::OrthogonalLightingOpenGLProcessorFactory().jinit_OrthogonalLightingOpenGLProcessorFactory_0();
            }
        }
        return ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OrthogonalLightingOpenGLProcessorFactory.jclinitstate[0] != 3) ::jclinit(::OrthogonalLightingOpenGLProcessorFactory);
        ::jstatic["OrthogonalLightingOpenGLProcessorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OrthogonalLightingOpenGLProcessorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OrthogonalLightingOpenGLProcessorFactory.staticGet_instance();
    }
}


