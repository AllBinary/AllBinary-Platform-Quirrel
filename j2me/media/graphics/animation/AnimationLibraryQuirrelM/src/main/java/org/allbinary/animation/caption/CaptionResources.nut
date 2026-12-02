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
// package org.allbinary.animation.caption

::CaptionResources <- class(::JObject) {
    static jclassname = "CaptionResources";
    static jpackage = "org.allbinary.animation.caption";
    static jinterfaces = " ";

    function initFields_CaptionResources() {
    }

    function jinit_CaptionResources_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CaptionResources();
        return this;
    }
    function staticGet_RESOURCE() {
        if (!("CaptionResources.RESOURCE" in ::jstatic)) {
            ::jstatic["CaptionResources.RESOURCE"] <- null;
            ::jstatic["CaptionResources.RESOURCE"] <- "/character_message_bubbled_box.png";
        }
        return ::jstatic["CaptionResources.RESOURCE"];
    }
    function staticSet_RESOURCE(value) {
        ::jstatic["CaptionResources.RESOURCE"] <- value;
        return value;
    };
}


