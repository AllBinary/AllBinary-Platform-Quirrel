/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.ag.ai

::DiveAndDirectionalTrackingAICompositeVisitorFactory <- class(::JObject) {
    static jclassname = "DiveAndDirectionalTrackingAICompositeVisitorFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";

    function initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory() {
    }

    function jinit_DiveAndDirectionalTrackingAICompositeVisitorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory();
        return this;
    }
    

    function getInstance_1(diveBombAI) {
        return ::Visitor.getInstance_0();
    }
}


