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

::TransformInfo <- class(::JObject) {
    static jclassname = "TransformInfo";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " TransformInfoInterface ";
    logUtil = null;
    commonStrings = null;
    abeClientInformation = null;
    isChild = false;
    name = null;
    storeName = null;
    objectFileName = null;
    anyType = null;
    objectConfigFileName = null;
    objectConfigInterface = null;
    template = null;
    templateFileName = null;
    dataFileName = null;
    data = null;

    function initFields_TransformInfo() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        this.isChild = false;
        this.name = null;
        this.storeName = null;
        this.objectFileName = null;
        this.anyType = null;
        this.objectConfigFileName = null;
        this.objectConfigInterface = null;
        this.template = null;
        this.templateFileName = null;
        this.dataFileName = null;
        this.data = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_TransformInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfo();
        return this;
    }
    

    function jinit_TransformInfo_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfo();
        this.setName_1(name);
        return this;
    }
    

    function jinit_TransformInfo_5(name, objectFileName, objectConfigFileName, templateFileName, dataFileName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfo();
        this.setName_1(name);
        this.setObjectFile_1(objectFileName);
        this.setObjectConfigFile_1(objectConfigFileName);
        this.setTemplateFile_1(templateFileName);
        this.setDataFile_1(dataFileName);
        return this;
    }
    

    function override_1(hashMap) {
        local transformInfoData = ::TransformInfoData.getInstance_0();
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        local aName = hashMap.get_1(transformInfoData.NAME);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aName)) {
            this.name = aName;
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("TransformInfo properties overridden for: ");
            stringBuffer.append_1(this.getName_0());
            stringBuffer.append_1("\n properties: ");
            stringBuffer.append_1(::jcall(hashMap, "toString_0"));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "override(HashMap hashMap)");
        }
        local aStoreName = hashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aStoreName)) {
            this.storeName = aStoreName;
        }
        local aObjectFileName = hashMap.get_1(transformInfoData.OBJECTFILENAME);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aObjectFileName)) {
            this.objectFileName = aObjectFileName;
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        stringBuffer.append_1(this.storeName);
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        local fileAbPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
        local aObject = hashMap.get_1(transformInfoData.OBJECT);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aObject)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("TransformInfo override view Object for: " + this.getName_0()), this, "override(HashMap hashMap)");
            }
            local fileDataString = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoObjectData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoObjectData.getInstance_0().ENCRYPTED_EXTENSION).get_1(::AbPath().jinit_AbPath_2(::jcall(fileAbPath, "toString_0"), aObject));
            if ((fileDataString != null)) {
                this.anyType = fileDataString;
            }
        }
        if (!::jcall(stringValidationUtil, "isEmpty_1", hashMap.get_1(transformInfoData.OBJECTCONFIG))) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("TransformInfo override ObjectConfig for: " + this.getName_0()), this, "override(HashMap hashMap)");
            }
            this.setObjectConfig_1(hashMap.get_1(transformInfoData.OBJECTCONFIG));
        }
        local objectConfigFileName = hashMap.get_1(transformInfoData.OBJECTCONFIGFILENAME);
        if (!::jcall(stringValidationUtil, "isEmpty_1", objectConfigFileName)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("TransformInfo override ObjectConfig File for: " + this.getName_0()), this, "override(HashMap hashMap)");
            }
            this.setObjectConfigFile_1(objectConfigFileName);
        }
        local type_ = hashMap.get_1(::OutputTypeData.getInstance_0().NAME);
        if (!::jcall(stringValidationUtil, "isEmpty_1", type_)) {
            if ((this.getObjectConfigInterface_0() == null)) {
                this.setObjectConfigInterface_1(::TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_1(this));
            }
            this.getObjectConfigInterface_0().setOutputTypeName_1(type_);
        }
        local aTemplateFileName = hashMap.get_1(transformInfoData.TEMPLATEFILENAME);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aTemplateFileName)) {
            this.templateFileName = aTemplateFileName;
        }
        local aTemplate = hashMap.get_1(transformInfoData.TEMPLATE);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aTemplate)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("TransformInfo override Template for: " + this.getName_0()), this, "override(HashMap hashMap)");
            }
            local fileDataString = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoTemplateData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION).get_1(::AbPath().jinit_AbPath_2(::jcall(fileAbPath, "toString_0"), aTemplate));
            if (!::jcall(stringValidationUtil, "isEmpty_1", fileDataString)) {
                this.template = fileDataString;
            }
        }
        local aDataFileName = hashMap.get_1(transformInfoData.DATAFILENAME);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aDataFileName)) {
            this.dataFileName = aDataFileName;
        }
        local aData = hashMap.get_1(transformInfoData.DATA);
        if (!::jcall(stringValidationUtil, "isEmpty_1", aData)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("TransformInfo override Data for: " + this.getName_0()), this, "override(HashMap hashMap)");
            }
            local fileDataString = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoDataData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoDataData.getInstance_0().ENCRYPTED_EXTENSION).get_1(::AbPath().jinit_AbPath_2(::jcall(fileAbPath, "toString_0"), aData));
            if (!::jcall(stringValidationUtil, "isEmpty_1", fileDataString)) {
                this.data = fileDataString;
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Name: ");
            stringBuffer.append_1(aName);
            stringBuffer.append_1("\nTemp Object File: ");
            stringBuffer.append_1(aObject);
            stringBuffer.append_1("\nTemp Object Config File: ");
            stringBuffer.append_1(::jcall(this.getObjectConfigFilePath_0(), "toString_0"));
            stringBuffer.append_1("\nTemp Template File: ");
            stringBuffer.append_1(aTemplate);
            stringBuffer.append_1("\nTemp Data File: ");
            stringBuffer.append_1(aData);
            stringBuffer.append_1("\nStore Name: ");
            stringBuffer.append_1(aStoreName);
            stringBuffer.append_1("\nObjectFile: ");
            stringBuffer.append_1(this.getObjectFile_0());
            stringBuffer.append_1("->TransformInfo");
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "TransformInfoInterface(HashMap)");
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
            this.logUtil.putF_3(this.log_0(), this, "override");
        }
    }
    

    function log_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Name: ");
        stringBuffer.append_1(this.name);
        stringBuffer.append_1("\nObject File: ");
        stringBuffer.append_1(this.objectFileName);
        stringBuffer.append_1("\nObject Config File Path: ");
        stringBuffer.append_1(this.getObjectConfigFile_0());
        stringBuffer.append_1("\nTemplate File: ");
        stringBuffer.append_1(this.templateFileName);
        stringBuffer.append_1("\nData File: ");
        stringBuffer.append_1(this.dataFileName);
        stringBuffer.append_1("\nStore Name: ");
        stringBuffer.append_1(this.storeName);
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1(this.getObjectFile_0());
        stringBuffer.append_1("->TransformInfo");
        stringBuffer.append_1("TransformInfoInterface(HashMap)");
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function getStoreName_0() {
        return this.storeName;
    }
    

    function setObject_1(anyType) {
        this.anyType = anyType;
    }
    

    function setObjectFile_1(value) {
        this.objectFileName = value;
    }
    

    function setTemplate_1(value) {
        this.template = value;
    }
    

    function setTemplateFile_1(value) {
        this.templateFileName = value;
    }
    

    function setObjectConfigFileName_1(value) {
        this.objectConfigFileName = value;
    }
    

    function setObjectConfigFile_1(value) {
        this.objectConfigFileName = value;
        this.setObjectConfigInterface_1(::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(this.abeClientInformation, this, this.getObjectConfigFilePath_0()));
    }
    

    function setObjectConfig_1(value) {
        local document = ::DomDocumentHelper.create_1(value);
        this.setObjectConfigInterface_1(::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(this.abeClientInformation, this, document));
    }
    

    function setDataFile_1(value) {
        this.dataFileName = value;
    }
    

    function setData_1(value) {
        this.data = value;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getObject_0() {
        return this.anyType;
    }
    

    function getObjectFile_0() {
        return this.objectFileName;
    }
    

    function getTemplate_0() {
        return this.template;
    }
    

    function getTemplateFile_0() {
        return this.templateFileName;
    }
    

    function getTemplateFilePath_0() {
        return ::AbFilePath().jinit_AbFilePath_1(this.getTemplateFile_0());
    }
    

    function getObjectConfigFilePath_0() {
        return ::AbFilePath().jinit_AbFilePath_1(this.getObjectConfigFile_0());
    }
    

    function getDataFilePath_0() {
        return ::AbFilePath().jinit_AbFilePath_1(this.getDataFile_0());
    }
    

    function getObjectConfigFile_0() {
        return this.objectConfigFileName;
    }
    

    function getData_0() {
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        local dataFileString = this.getDataFile_0();
        if (!::jcall(stringValidationUtil, "isEmpty_1", dataFileString)) {
            try {
                local fileData = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoDataData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoDataData.getInstance_0().ENCRYPTED_EXTENSION).get_1(this.getDataFilePath_0());
                if (!::jcall(stringValidationUtil, "isEmpty_1", this.data)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        this.logUtil.putF_3(("Data File overriding existing data: " + ::jstr(this.getDataFilePath_0())), this, "getData()");
                    }
                }
                this.data = fileData;
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                    this.logUtil.put_4(("Could Not Load Data from: " + ::jstr(this.getDataFile_0())), this, "getData()", e);
                }
                } else {
                    throw jcaught0;
                }
            }
        }
        try {
            if (!::jcall(stringValidationUtil, "isEmpty_1", this.data)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                    this.logUtil.putF_3(("Data: " + ::XmlDocumentHelper.toString_1(::DomDocumentHelper.create_1(this.data))), this, "getData()");
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("Name: ");
                    stringBuffer.append_1(this.name);
                    stringBuffer.append_1("\nEmpty Data For: ");
                    stringBuffer.append_1(dataFileString);
                    stringBuffer.append_1("\nPath: ");
                    stringBuffer.append_1(this.getDataFilePath_0().toFileSystemString_0());
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "getData()");
                    }
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(("Could Not Preview Data: " + this.data), this, "getData()", e);
            }
            } else {
                throw jcaught1;
            }
        }
        return this.data;
    }
    

    function getDataDocument_0() {
        local localData = this.getData_0();
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (::jcall(stringValidationUtil, "isEmpty_1", localData)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.putF_3("No Data So Creating New Document", this, "getDataDocument()");
            }
            return ::DomDocumentHelper.create_0();
        } else {
            local document = ::DomDocumentHelper.create_1(localData);
            return document;
        }
    }
    

    function getDataFile_0() {
        return this.dataFileName;
    }
    

    function toHashMap_0() {
        local transformInfoData = ::TransformInfoData.getInstance_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(transformInfoData.NAME, this.name);
        hashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
        hashMap.put_2(transformInfoData.OBJECTFILENAME, this.objectFileName);
        hashMap.put_2(transformInfoData.OBJECT, this.anyType);
        hashMap.put_2(transformInfoData.OBJECTCONFIGFILENAME, this.getObjectConfigFile_0());
        hashMap.put_2(transformInfoData.OBJECTCONFIG, ::Encoder.encode_1(::jcall(::jcall(this.getObjectConfigInterface_0(), "toString_0"), "getBytes_0")));
        hashMap.put_2(transformInfoData.TEMPLATEFILENAME, this.templateFileName);
        hashMap.put_2(transformInfoData.TEMPLATE, this.template);
        hashMap.put_2(transformInfoData.DATAFILENAME, this.dataFileName);
        hashMap.put_2(transformInfoData.DATA, ::Encoder.encode_1(::jcall(this.data, "getBytes_0")));
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        hashMap.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        return hashMap;
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(this.name);
        vector.add_1(this.storeName);
        vector.add_1(this.objectFileName);
        vector.add_1(this.anyType);
        vector.add_1(this.getObjectConfigFile_0());
        vector.add_1(::Encoder.encode_1(::jcall(::jcall(this.getObjectConfigInterface_0(), "toString_0"), "getBytes_0")));
        vector.add_1(this.templateFileName);
        vector.add_1(this.template);
        vector.add_1(this.dataFileName);
        vector.add_1(::Encoder.encode_1(::jcall(this.data, "getBytes_0")));
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        vector.add_1(time);
        vector.add_1(time);
        return vector;
    }
    

    function getKey_0() {
        return this.getName_0();
    }
    

    function setChild_0() {
        this.isChild = true;
    }
    

    function isChild_0() {
        return this.isChild;
    }
    

    function getObjectConfigInterface_0() {
        return this.objectConfigInterface;
    }
    

    function setObjectConfigInterface_1(objectConfigInterface) {
        this.objectConfigInterface = objectConfigInterface;
    }
}


