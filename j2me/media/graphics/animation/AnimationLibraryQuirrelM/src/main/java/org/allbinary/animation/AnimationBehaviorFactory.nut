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
// package org.allbinary.animation

::AnimationBehaviorFactory <- class(::JObject) {
    static jclassname = "AnimationBehaviorFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_AnimationBehaviorFactory() {
    }

    function jinit_AnimationBehaviorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnimationBehaviorFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("AnimationBehaviorFactory.instance" in ::jstatic)) {
            ::jstatic["AnimationBehaviorFactory.instance"] <- null;
            ::jstatic["AnimationBehaviorFactory.instance"] <- ::AnimationBehaviorFactory().jinit_AnimationBehaviorFactory_0();
        }
        return ::jstatic["AnimationBehaviorFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AnimationBehaviorFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AnimationBehaviorFactory.staticGet_instance();
    }
    

    function getOrCreateInstance_0() {
        return ::AnimationBehavior.getInstance_0();
    }
}


