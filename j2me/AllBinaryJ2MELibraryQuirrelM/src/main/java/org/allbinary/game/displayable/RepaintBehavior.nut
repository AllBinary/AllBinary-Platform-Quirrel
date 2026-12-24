/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.displayable

::RepaintBehavior <- class(::JObject) {
    static jclassname = "RepaintBehavior";
    static jpackage = "org.allbinary.game.displayable";
    static jinterfaces = " ";
    static jclinitstate = [0, "RepaintBehavior"];
    logUtil = null;
    NAME = null;

    function initFields_RepaintBehavior() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.NAME = "RepaintBehavior";
    }

    function jinit_RepaintBehavior_0() {
        if (::RepaintBehavior.jclinitstate[0] != 3) ::jclinit(::RepaintBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RepaintBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::RepaintBehavior.jclinitstate[0] != 3) {
            ::jclinit(::RepaintBehavior);
            if (!("RepaintBehavior.instance" in ::jstatic)) {
                ::jstatic["RepaintBehavior.instance"] <- null;
                ::jstatic["RepaintBehavior.instance"] <- ::RepaintBehavior().jinit_RepaintBehavior_0();
            }
        }
        return ::jstatic["RepaintBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::RepaintBehavior.jclinitstate[0] != 3) ::jclinit(::RepaintBehavior);
        ::jstatic["RepaintBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RepaintBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RepaintBehavior.staticGet_instance();
    }
    

    function repaint_1(canvas) {
    }
    

    function onChangeRepaint_1(canvas) {
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if (features.isFeature_1(openGLFeatureFactory.OPENGL)) {
            ::DisplayInfoSingleton.getInstance_0().process_0();
        } else {
            local thread = ::Thread().jinit_Thread_2(::RepaintRunnable().jinit_RepaintRunnable_1(canvas), this.NAME);
            thread.start_0();
        }
    }
}


