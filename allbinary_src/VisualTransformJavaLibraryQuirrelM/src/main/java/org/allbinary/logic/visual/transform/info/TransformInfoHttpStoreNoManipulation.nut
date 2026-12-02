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

::TransformInfoHttpStoreNoManipulation <- class(::TransformInfoHttpStore) {
    static jclassname = "TransformInfoHttpStoreNoManipulation";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";

    function initFields_TransformInfoHttpStoreNoManipulation() {
    }
    

    function jinit_TransformInfoHttpStoreNoManipulation_2(propertiesHashMap, pageContext) {
        ::TransformInfoHttpStore.jinit_TransformInfoHttpStore_2.call(this, propertiesHashMap, pageContext);
        this.initFields_TransformInfoHttpStoreNoManipulation();
        return this;
    }
    

    function setObjectConfigFile_1(value) {
        this.setObjectConfigFileName_1(value);
        this.setObjectConfigInterface_1(::TransformInfoObjectConfigNoManipulationFactory.getInstance_0().getInstance_2(this, this.getObjectConfigFilePath_0()));
    }
    

    function setObjectConfig_1(value) {
        throw ::Exception().jinit_Exception_1("Should not set from config");
    }
}


