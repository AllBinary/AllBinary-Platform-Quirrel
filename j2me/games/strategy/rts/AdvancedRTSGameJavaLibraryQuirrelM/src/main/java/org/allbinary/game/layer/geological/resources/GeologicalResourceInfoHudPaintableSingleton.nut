/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

::GeologicalResourceInfoHudPaintableSingleton <- class(::JObject) {
    static jclassname = "GeologicalResourceInfoHudPaintableSingleton";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeologicalResourceInfoHudPaintableSingleton"];

    function initFields_GeologicalResourceInfoHudPaintableSingleton() {
    }

    function jinit_GeologicalResourceInfoHudPaintableSingleton_0() {
        if (::GeologicalResourceInfoHudPaintableSingleton.jclinitstate[0] != 3) ::jclinit(::GeologicalResourceInfoHudPaintableSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeologicalResourceInfoHudPaintableSingleton();
        return this;
    }
    function staticGet_instance() {
        if (::GeologicalResourceInfoHudPaintableSingleton.jclinitstate[0] != 3) {
            ::jclinit(::GeologicalResourceInfoHudPaintableSingleton);
            if (!("GeologicalResourceInfoHudPaintableSingleton.instance" in ::jstatic)) {
                ::jstatic["GeologicalResourceInfoHudPaintableSingleton.instance"] <- null;
                ::jstatic["GeologicalResourceInfoHudPaintableSingleton.instance"] <- ::GeologicalResourceInfoHudPaintable().jinit_GeologicalResourceInfoHudPaintable_0();
            }
        }
        return ::jstatic["GeologicalResourceInfoHudPaintableSingleton.instance"];
    }
    function staticSet_instance(value) {
        if (::GeologicalResourceInfoHudPaintableSingleton.jclinitstate[0] != 3) ::jclinit(::GeologicalResourceInfoHudPaintableSingleton);
        ::jstatic["GeologicalResourceInfoHudPaintableSingleton.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeologicalResourceInfoHudPaintableSingleton, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GeologicalResourceInfoHudPaintableSingleton.staticGet_instance();
    }
}


