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
// package org.allbinary.game.displayable.canvas

::TitleResource <- class(::JObject) {
    static jclassname = "TitleResource";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_TitleResource() {
    }

    function jinit_TitleResource_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TitleResource();
        return this;
    }
    function staticGet_RESOURCE_TITLE() {
        if (!("TitleResource.RESOURCE_TITLE" in ::jstatic)) {
            ::jstatic["TitleResource.RESOURCE_TITLE"] <- null;
            ::jstatic["TitleResource.RESOURCE_TITLE"] <- "/title_sprite_100_by_100.png";
        }
        return ::jstatic["TitleResource.RESOURCE_TITLE"];
    }
    function staticSet_RESOURCE_TITLE(value) {
        ::jstatic["TitleResource.RESOURCE_TITLE"] <- value;
        return value;
    };
}


