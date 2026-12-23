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
// package org.allbinary.logic.visual.transform

::BasicTransformer <- class(::AbTransformer) {
    static jclassname = "BasicTransformer";
    static jpackage = "org.allbinary.logic.visual.transform";
    static jinterfaces = " ";
    logUtil = null;
    streamUtil = null;
    abeClientInformation = null;

    function initFields_BasicTransformer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.streamUtil = ::StreamUtil.getInstance_0();
        ;
    }
    

    function jinit_BasicTransformer_2(abeClientInformation, transformInfoInterface) {
        ::AbTransformer.jinit_AbTransformer_1.call(this, transformInfoInterface);
        this.initFields_BasicTransformer();
        this.abeClientInformation = abeClientInformation;
        this.setTemplateAsInputStream_0();
        return this;
    }
    

    function setEncryptedTemplateFileAsInputStream_1(file) {
        local outputStream = null;
        local inputStream = null;
        local jthrown0 = null;
        try {
            try {
            outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            inputStream = ::AbFileInputStream.createFromAbFile_1(file);
            outputStream = this.streamUtil.get_3(inputStream, outputStream, ::jnewarray(16384, 0));
            local abCrypt = ::AbCrypt().jinit_AbCrypt_2(::KeySpecFactory.staticGet_DESEDE(), ::AbKeys.getInstance_0().getKey_2(this.abeClientInformation, file.getAbsolutePath_0()));
            local decrypted = abCrypt.decrypt_1(outputStream.toByteArray_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Decrypted Template: \n" + ::jstr(::jnewstring(decrypted))), this, "setEncryptedTemplateFileAsInputStream(file)");
            }
            this.setInputStream_1(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(decrypted));
            this.setURIResolver_1(::BasicUriResolver().jinit_BasicUriResolver_1(::TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Failed to get Encrypted File: ");
                stringBuffer.append_1(file.getPath_0());
                stringBuffer.append_1(" \nName:");
                stringBuffer.append_1(::jcall(file, "getName_0"));
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "setEncryptedTemplateFileAsInputStream()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            this.streamUtil.close_1(outputStream);
            this.streamUtil.close_1(inputStream);
        if (jthrown0 != null) throw jthrown0;
    }
    

    function setEncryptedTemplateAsInputStream_0() {
        local outputStream = null;
        local inputStream = null;
        local jthrown1 = null;
        try {
            try {
            outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            inputStream = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(::jcall(this.getTransformInfoInterface_0().getTemplate_0(), "getBytes_0"));
            outputStream = this.streamUtil.get_3(inputStream, outputStream, ::jnewarray(16384, 0));
            local abCrypt = ::AbCrypt().jinit_AbCrypt_2(::KeySpecFactory.staticGet_DESEDE(), ::AbKeys.getInstance_0().getKey_2(this.abeClientInformation, ::jcall(this.getTransformInfoInterface_0(), "getName_0")));
            local decrypted = abCrypt.decrypt_1(outputStream.toByteArray_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Decrypted Template: \n" + ::jcall(decrypted, "toString_0")), this, "setEncryptedTemplateAsInputStream()");
            }
            this.setInputStream_1(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(decrypted));
            this.setURIResolver_1(::BasicUriResolver().jinit_BasicUriResolver_1(::TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION));
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(("Failed to set with template: " + ::jstr(this.getTransformInfoInterface_0().getTemplateFilePath_0())), this, "setEncryptedTemplateFileAsInputStream()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            this.streamUtil.close_1(outputStream);
            this.streamUtil.close_1(inputStream);
        if (jthrown1 != null) throw jthrown1;
    }
    

    function setTemplateAsInputStream_0() {
        local inputStream = null;
        local outputStream = null;
        local jthrown2 = null; local jfin2 = null; local jret2 = null;
        try {
            try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()");
            }
            local transformInfoTemplateData = ::TransformInfoTemplateData.getInstance_0();
            local pathUtil = ::PathUtil.getInstance_0();
            if ((this.getTransformInfoInterface_0().getTemplateFilePath_0() != null)) {
                local extension = pathUtil.getExtensionWithAbPath_1(this.getTransformInfoInterface_0().getTemplateFilePath_0());
                local filePath = pathUtil.getWithoutExtensionWithAbPath_1(this.getTransformInfoInterface_0().getTemplateFilePath_0());
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                    this.logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()");
                }
                if ((::jcall(extension, "compareTo_1", transformInfoTemplateData.UNCRYPTED_EXTENSION) == 0)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1(filePath);
                    stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
                    stringBuffer.append_1(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    local encFile = ::AbFile.createAbFile_1(::jcall(stringBuffer, "toString_0"));
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                        this.logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()");
                    }
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                        stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1("Encrypted Template File isFile=");
                        stringBuffer.appendboolean_1(encFile.isFile_0());
                        stringBuffer.append_1("\nEncTemplateFilePath: ");
                        stringBuffer.append_1(encFile.getPath_0());
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "setTemplateAsInputStream()");
                    }
                    if (encFile.isFile_0()) {
                        this.setEncryptedTemplateFileAsInputStream_1(encFile);
                        { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                    } else {
                        local file = ::AbFile.createAbFileFromAbPath_1(this.getTransformInfoInterface_0().getTemplateFilePath_0());
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                            this.logUtil.putF_3(this.getTransformInfoInterface_0().log_0(), this, "setTemplateAsInputStream()");
                        }
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                            this.logUtil.putF_3(("Template File isFile=" + ::jstr(file.isFile_0())), this, "setTemplateAsInputStream()");
                        }
                        if (file.isFile_0()) {
                            inputStream = ::AbFileInputStream.createFromAbFile_1(file);
                            outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
                            outputStream = this.streamUtil.get_3(inputStream, outputStream, ::jnewarray(16384, 0));
                            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                                this.logUtil.putF_3(("Template: " + ::jcall(outputStream, "toString_0")), this, "getTemplateAsInputStream()");
                            }
                            this.setInputStream_1(::ByteArrayInputStream().jinit_ByteArrayInputStream_1(outputStream.toByteArray_0()));
                            this.setURIResolver_1(::BasicUriResolver().jinit_BasicUriResolver_1(transformInfoTemplateData.UNCRYPTED_EXTENSION));
                            { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                        }
                    }
                } else if ((::jcall(extension, "compareTo_1", transformInfoTemplateData.ENCRYPTED_EXTENSION) == 0)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1(filePath);
                    stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
                    stringBuffer.append_1(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    local file = ::AbFile.createAbFile_1(::jcall(stringBuffer, "toString_0"));
                    if (file.isFile_0()) {
                        this.setEncryptedTemplateFileAsInputStream_1(file);
                    }
                } else {
                    throw ::Exception().jinit_Exception_1(("View Template File Type Is Not Recognized: " + ::jstr(this.getTransformInfoInterface_0().getTemplateFilePath_0())));
                }
            } else {
                this.setEncryptedTemplateAsInputStream_0();
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4("Failed to get Template Data", this, "setTemplateAsInputStream()", e);
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
        } catch (jfinally2) {
            if (jfinally2 != ::jfinallyjump) jthrown2 = jfinally2;
        }
            this.streamUtil.close_1(outputStream);
            this.streamUtil.close_1(inputStream);
        if (jthrown2 != null) throw jthrown2;
        if (jfin2 != null) {
            if (jfin2 == "r:") return jret2;
        }
        throw ::Exception().jinit_Exception_1("Error setTemplateAsInputStream()");
    }
}


