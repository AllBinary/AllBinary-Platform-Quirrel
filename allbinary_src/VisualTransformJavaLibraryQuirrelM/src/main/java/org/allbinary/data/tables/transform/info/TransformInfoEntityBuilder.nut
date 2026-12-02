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
// package org.allbinary.data.tables.transform.info

::TransformInfoEntityBuilder <- class(::JObject) {
    static jclassname = "TransformInfoEntityBuilder";
    static jpackage = "org.allbinary.data.tables.transform.info";
    static jinterfaces = " ";

    function initFields_TransformInfoEntityBuilder() {
    }

    function jinit_TransformInfoEntityBuilder_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoEntityBuilder();
        return this;
    }
    

    function getInstance_0() {
        return ::TransformInfoEntityFactory.getInstance_3(::TransformInfoObjectConfigGeneratorFactory.getInstance_0(), ::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), ::TransformInfoHttpStoreFactory.getInstance_0());
    }
}


