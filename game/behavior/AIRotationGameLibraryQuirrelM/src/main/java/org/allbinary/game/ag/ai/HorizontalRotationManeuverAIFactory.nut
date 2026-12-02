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

::HorizontalRotationManeuverAIFactory <- class(::JObject) {
    static jclassname = "HorizontalRotationManeuverAIFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_HorizontalRotationManeuverAIFactory() {
    }

    function jinit_HorizontalRotationManeuverAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HorizontalRotationManeuverAIFactory();
        return this;
    }
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        return ::HorizontaRotationManeuverAI().jinit_HorizontaRotationManeuverAI_2(ownerLayerInterface, gameInput);
    }
}


