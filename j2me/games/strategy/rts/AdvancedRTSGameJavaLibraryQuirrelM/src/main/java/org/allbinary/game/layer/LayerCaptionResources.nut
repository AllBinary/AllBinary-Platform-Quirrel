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
    static jclinitstate = [0, "LayerCaptionResources"];
    RESOURCE = null;

    function initFields_LayerCaptionResources() {
        this.RESOURCE = "/unit_message_bubbled_box.png";
    }
    function staticGet_instance() {
        if (::LayerCaptionResources.jclinitstate[0] != 3) {
            ::jclinit(::LayerCaptionResources);
            if (!("LayerCaptionResources.instance" in ::jstatic)) {
                ::jstatic["LayerCaptionResources.instance"] <- null;
                ::jstatic["LayerCaptionResources.instance"] <- ::LayerCaptionResources().jinit_LayerCaptionResources_0();
            }
        }
        return ::jstatic["LayerCaptionResources.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerCaptionResources.jclinitstate[0] != 3) ::jclinit(::LayerCaptionResources);
        ::jstatic["LayerCaptionResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerCaptionResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LayerCaptionResources.staticGet_instance();
    }
    

    function jinit_LayerCaptionResources_0() {
        if (::LayerCaptionResources.jclinitstate[0] != 3) ::jclinit(::LayerCaptionResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerCaptionResources();
        return this;
    }
}


