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
// package org.allbinary.layer

::AllBinaryLayerFactory <- class(::JObject) {
    static jclassname = "AllBinaryLayerFactory";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " AllBinaryLayerFactoryInterface ";
    rectangle = null;

    function initFields_AllBinaryLayerFactory() {
        ;
    }
    

    function jinit_AllBinaryLayerFactory_1(rectangle) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryLayerFactory();
        this.rectangle = rectangle;
        return this;
    }
    

    function getInstance_0() {
        return ::AllBinaryLayer().jinit_AllBinaryLayer_3(::StringUtil.getInstance_0().EMPTY_STRING, this.rectangle, ::ViewPosition.getInstanceD_0());
    }
}


