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
// package org.allbinary.logic.visual.transform.data

::TransformHttpRequestDocumentFactory <- class(::JObject) {
    static jclassname = "TransformHttpRequestDocumentFactory";
    static jpackage = "org.allbinary.logic.visual.transform.data";
    static jinterfaces = " ";

    function initFields_TransformHttpRequestDocumentFactory() {
    }
    

    function jinit_TransformHttpRequestDocumentFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformHttpRequestDocumentFactory();
        return this;
    }
    

    function getInstance_2(pageContext, weblisketSession) {
        return ::TransformHttpRequestDocument().jinit_TransformHttpRequestDocument_2(pageContext, weblisketSession);
    }
}


