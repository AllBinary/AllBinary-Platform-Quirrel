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
// package org.allbinary.data.tree.dom.document

::DomDocumentFileHelper <- class(::JObject) {
    static jclassname = "DomDocumentFileHelper";
    static jpackage = "org.allbinary.data.tree.dom.document";
    static jinterfaces = " ";

    function initFields_DomDocumentFileHelper() {
    }
    

    function jinit_DomDocumentFileHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DomDocumentFileHelper();
        return this;
    }
    

    function createDocument_1(xmlFile) {
        try {
            return ::DomDocumentHelper.create_1(::AbFileInputStream.createFromAbFile_1(xmlFile));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function save_2(file, document) {
        local dataOutputStream = null;
        local jthrown1 = null;
        try {
            try {
            local copyTransformerFactory = ::TransformerFactory.newInstance_0();
            local copyTransformer = copyTransformerFactory.newTransformer_0();
            local domSource = ::DOMSource().jinit_DOMSource_1(document);
            if (file.isFile_0()) {
                file.delete_0();
            }
            file.createNewFile_0();
            dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(file);
            local streamResult = ::StreamResult().jinit_StreamResult_1(dataOutputStream);
            copyTransformer.transform_2(domSource, streamResult);
            dataOutputStream.flush_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            ::StreamUtil.getInstance_0().close_1(dataOutputStream);
        if (jthrown1 != null) throw jthrown1;
    }
}


