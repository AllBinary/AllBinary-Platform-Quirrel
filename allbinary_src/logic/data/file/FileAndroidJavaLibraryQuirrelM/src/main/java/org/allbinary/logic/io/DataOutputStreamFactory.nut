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
// package org.allbinary.logic.io

::DataOutputStreamFactory <- class(::JObject) {
    static jclassname = "DataOutputStreamFactory";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";

    function initFields_DataOutputStreamFactory() {
    }

    function jinit_DataOutputStreamFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DataOutputStreamFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("DataOutputStreamFactory.instance" in ::jstatic)) {
            ::jstatic["DataOutputStreamFactory.instance"] <- null;
            ::jstatic["DataOutputStreamFactory.instance"] <- ::DataOutputStreamFactory().jinit_DataOutputStreamFactory_0();
        }
        return ::jstatic["DataOutputStreamFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DataOutputStreamFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::DataOutputStreamFactory.staticGet_instance();
    }
    

    function getInstanceForAbFile_1(file) {
        local idFileOutputStream = ::AbFileOutputStream.createFromAbFile_1(file);
        local idOutData = ::AbDataOutputStream().jinit_AbDataOutputStream_1(idFileOutputStream);
        return idOutData;
    }
    

    function getInstance_2(filePath, fileName) {
        local fileStreamFactory = ::FileStreamFactory.getInstance_0();
        local fileOutputStream = fileStreamFactory.getFileOutputStreamInstance_2(filePath, fileName);
        local idOutData = ::AbDataOutputStream().jinit_AbDataOutputStream_1(fileOutputStream);
        return idOutData;
    }
}


