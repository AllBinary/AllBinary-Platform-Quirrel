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
// package org.allbinary.data.tree.dom

::SimpleTransform <- class(::JObject) {
    static jclassname = "SimpleTransform";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";
    xsltFilePath = null;
    dataFilePath = null;

    function initFields_SimpleTransform() {
        ;
        ;
    }
    

    function jinit_SimpleTransform_2(xsltFilePath, dataFilePath) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SimpleTransform();
        this.xsltFilePath = xsltFilePath;
        this.dataFilePath = dataFilePath;
        return this;
    }
    

    function transform_0() {
        local inputStream = ::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(::AbFile.createAbFileFromAbPath_1(this.xsltFilePath));
        local document = ::DomDocumentHelper.create_1(::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(::AbFile.createAbFileFromAbPath_1(this.dataFilePath)));
        local result = ::XslHelper.getInstance_0().translate_2(::StreamSource().jinit_StreamSource_1(inputStream), ::StreamSource().jinit_StreamSource_1(::StringBufferInputStream().jinit_StringBufferInputStream_1(::XmlDocumentHelper.toString_1(document))));
        return result;
    }
}


