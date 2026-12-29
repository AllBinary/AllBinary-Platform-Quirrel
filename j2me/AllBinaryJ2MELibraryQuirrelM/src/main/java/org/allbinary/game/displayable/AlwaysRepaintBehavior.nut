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

::AlwaysRepaintBehavior <- class(::RepaintBehavior) {
    static jclassname = "AlwaysRepaintBehavior";
    static jpackage = "org.allbinary.game.displayable";
    static jinterfaces = " ";
    static jclinitstate = [0, "AlwaysRepaintBehavior"];
    NAME_pAlwaysRepaintBehavior = null;

    function initFields_AlwaysRepaintBehavior() {
        this.NAME_pAlwaysRepaintBehavior = "AlwaysRepaintBehavior";
    }

    function jinit_AlwaysRepaintBehavior_0() {
        if (::AlwaysRepaintBehavior.jclinitstate[0] != 3) ::jclinit(::AlwaysRepaintBehavior);
        ::RepaintBehavior.jinit_RepaintBehavior_0.call(this);
        this.initFields_AlwaysRepaintBehavior();
        return this;
    }
    function staticGet_instanceC() {
        if (::AlwaysRepaintBehavior.jclinitstate[0] != 3) {
            ::jclinit(::AlwaysRepaintBehavior);
            if (!("AlwaysRepaintBehavior.instanceC" in ::jstatic)) {
                ::jstatic["AlwaysRepaintBehavior.instanceC"] <- null;
                ::jstatic["AlwaysRepaintBehavior.instanceC"] <- ::AlwaysRepaintBehavior().jinit_AlwaysRepaintBehavior_0();
            }
        }
        return ::jstatic["AlwaysRepaintBehavior.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::AlwaysRepaintBehavior.jclinitstate[0] != 3) ::jclinit(::AlwaysRepaintBehavior);
        ::jstatic["AlwaysRepaintBehavior.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AlwaysRepaintBehavior, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::AlwaysRepaintBehavior.staticGet_instanceC();
    }
    

    function repaint_1(canvas) {
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if (features.isFeature_1(openGLFeatureFactory.OPENGL)) {
            ::DisplayInfoSingleton.getInstance_0().process_0();
        } else {
            local thread = ::Thread().jinit_Thread_2(::RepaintRunnable().jinit_RepaintRunnable_1(canvas), this.NAME_pAlwaysRepaintBehavior);
            thread.start_0();
        }
    }
    

    function onChangeRepaint_1(canvas) {
    }
}


