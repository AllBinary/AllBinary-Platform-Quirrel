/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer

::LayerCaptionResources <- class(::JObject) {
    static jclassname = "LayerCaptionResources";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    RESOURCE = null;

    function initFields_LayerCaptionResources() {
        this.RESOURCE = "/unit_message_bubbled_box.png";
    }
    function staticGet_instance() {
        if (!("LayerCaptionResources.instance" in ::jstatic)) {
            ::jstatic["LayerCaptionResources.instance"] <- null;
            ::jstatic["LayerCaptionResources.instance"] <- ::LayerCaptionResources().jinit_LayerCaptionResources_0();
        }
        return ::jstatic["LayerCaptionResources.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LayerCaptionResources.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LayerCaptionResources.staticGet_instance();
    }
    

    function jinit_LayerCaptionResources_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerCaptionResources();
        return this;
    }
}


