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
// package org.allbinary.logic.visual.transform.info.viewObject

::TransformInfoObjectData <- class(::JObject) {
    static jclassname = "TransformInfoObjectData";
    static jpackage = "org.allbinary.logic.visual.transform.info.viewObject";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoObjectData"];
    UNCRYPTED_EXTENSION = null;
    ENCRYPTED_EXTENSION = null;

    function initFields_TransformInfoObjectData() {
        this.UNCRYPTED_EXTENSION = "class";
        this.ENCRYPTED_EXTENSION = "abw";
    }
    function staticGet_instance() {
        if (::TransformInfoObjectData.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoObjectData);
            if (!("TransformInfoObjectData.instance" in ::jstatic)) {
                ::jstatic["TransformInfoObjectData.instance"] <- null;
                ::jstatic["TransformInfoObjectData.instance"] <- ::TransformInfoObjectData().jinit_TransformInfoObjectData_0();
            }
        }
        return ::jstatic["TransformInfoObjectData.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoObjectData.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectData);
        ::jstatic["TransformInfoObjectData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoObjectData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoObjectData.staticGet_instance();
    }
    

    function jinit_TransformInfoObjectData_0() {
        if (::TransformInfoObjectData.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectData();
        return this;
    }
}


