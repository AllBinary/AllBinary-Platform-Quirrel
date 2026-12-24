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
// package org.allbinary.logic.visual.transform.info

::TransformInfoHttpStoreFactory <- class(::JObject) {
    static jclassname = "TransformInfoHttpStoreFactory";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " TransformInfoFactoryInterface ";
    static jclinitstate = [0, "TransformInfoHttpStoreFactory"];

    function initFields_TransformInfoHttpStoreFactory() {
    }
    function staticGet_instance() {
        if (::TransformInfoHttpStoreFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoHttpStoreFactory);
            if (!("TransformInfoHttpStoreFactory.instance" in ::jstatic)) {
                ::jstatic["TransformInfoHttpStoreFactory.instance"] <- null;
                ::jstatic["TransformInfoHttpStoreFactory.instance"] <- ::TransformInfoHttpStoreFactory().jinit_TransformInfoHttpStoreFactory_0();
            }
        }
        return ::jstatic["TransformInfoHttpStoreFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoHttpStoreFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoHttpStoreFactory);
        ::jstatic["TransformInfoHttpStoreFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoHttpStoreFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoHttpStoreFactory.staticGet_instance();
    }
    

    function jinit_TransformInfoHttpStoreFactory_0() {
        if (::TransformInfoHttpStoreFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoHttpStoreFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoHttpStoreFactory();
        return this;
    }
    

    function getInstance_3(databaseHashMap, propertiesHashMap, pageContext) {
        return ::TransformInfoHttpStore().jinit_TransformInfoHttpStore_3(databaseHashMap, propertiesHashMap, pageContext);
    }
}


