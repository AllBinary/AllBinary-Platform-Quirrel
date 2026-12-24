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
// package org.allbinary.ai

::ArtificialIntelligence <- class(::JObject) {
    static jclassname = "ArtificialIntelligence";
    static jpackage = "org.allbinary.ai";
    static jinterfaces = " ArtificialIntelligenceInterface ";
    static jclinitstate = [0, "ArtificialIntelligence"];

    function initFields_ArtificialIntelligence() {
    }
    function staticGet_AI_ID() {
        if (!("ArtificialIntelligence.AI_ID" in ::jstatic)) ::jstatic["ArtificialIntelligence.AI_ID"] <- 2;
        return ::jstatic["ArtificialIntelligence.AI_ID"];
    }
    function staticSet_AI_ID(value) {
        if (::ArtificialIntelligence.jclinitstate[0] != 3) ::jclinit(::ArtificialIntelligence);
        ::jstatic["ArtificialIntelligence.AI_ID"] <- value;
        return value;
    };
    function staticGet_instance() {
        if (::ArtificialIntelligence.jclinitstate[0] != 3) {
            ::jclinit(::ArtificialIntelligence);
            if (!("ArtificialIntelligence.instance" in ::jstatic)) {
                ::jstatic["ArtificialIntelligence.instance"] <- null;
                ::jstatic["ArtificialIntelligence.instance"] <- ::ArtificialIntelligence().jinit_ArtificialIntelligence_0();
            }
        }
        return ::jstatic["ArtificialIntelligence.instance"];
    }
    function staticSet_instance(value) {
        if (::ArtificialIntelligence.jclinitstate[0] != 3) ::jclinit(::ArtificialIntelligence);
        ::jstatic["ArtificialIntelligence.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ArtificialIntelligence, ["AI_ID", "instance"]);
    }
    

    function getInstance_0() {
        return ::ArtificialIntelligence.staticGet_instance();
    }
    

    function jinit_ArtificialIntelligence_0() {
        if (::ArtificialIntelligence.jclinitstate[0] != 3) ::jclinit(::ArtificialIntelligence);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ArtificialIntelligence();
        return this;
    }
    

    function processAI_1(layerManager) {
    }
    

    function getId_0() {
        return 1;
    }
}


