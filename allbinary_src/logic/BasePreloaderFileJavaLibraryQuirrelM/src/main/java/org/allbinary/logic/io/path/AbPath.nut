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
// package org.allbinary.logic.io.path

::AbPath <- class(::JObject) {
    static jclassname = "AbPath";
    static jpackage = "org.allbinary.logic.io.path";
    static jinterfaces = " ";
    commonSeps = null;
    abPathData = null;
    abPathUtil = null;
    EMPTY_STRING = null;
    schema = null;
    path = null;
    nameP = null;
    hasSchemaP = false;
    numberOfSeps = 0;

    function initFields_AbPath() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.abPathData = ::AbPathData.getInstance_0();
        this.abPathUtil = ::PathUtil.getInstance_0();
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.schema = this.EMPTY_STRING;
        this.path = this.EMPTY_STRING;
        this.nameP = this.EMPTY_STRING;
        this.hasSchemaP = false;
        this.numberOfSeps = 0;
    }
    function staticGet_NETWORK_SEP() {
        if (!("AbPath.NETWORK_SEP" in ::jstatic)) {
            ::jstatic["AbPath.NETWORK_SEP"] <- null;
            ::jstatic["AbPath.NETWORK_SEP"] <- ":/";
        }
        return ::jstatic["AbPath.NETWORK_SEP"];
    }
    function staticSet_NETWORK_SEP(value) {
        ::jstatic["AbPath.NETWORK_SEP"] <- value;
        return value;
    };
    

    function createAbPath_0() {
        try {
            local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
            return ::AbPath().jinit_AbPath_2(EMPTY_STRING, EMPTY_STRING);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local ex = jcaught0;
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function jinit_AbPath_2(aPath, name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbPath();
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!::jcall(stringValidationUtil, "isEmpty_1", aPath)) {
            this.schema = this.getSchema_1(aPath);
            this.nameP = name;
            this.path = this.abPathUtil.adjustEnd_1(this.abPathUtil.adjust_1(this.getPathFromPath_1(aPath)));
        } else {
            this.init_0();
            if (!::jcall(stringValidationUtil, "isEmpty_1", name)) {
                this.nameP = name;
            }
        }
        return this;
    }
    

    function init_0() {
        this.schema = this.EMPTY_STRING;
        this.setPath_1(this.abPathData.SEPARATOR);
        this.nameP = this.EMPTY_STRING;
    }
    

    function getSchema_1(aPath) {
        local beginIndex = ::jcall(aPath, "indexOf_1", this.commonSeps.COLON);
        if ((beginIndex >= 0)) {
            this.hasSchemaP = true;
            return ::jcall(aPath, "substring_2", 0, beginIndex);
        }
        this.hasSchemaP = false;
        return this.EMPTY_STRING;
    }
    

    function hasSchema_0() {
        return this.hasSchemaP;
    }
    

    function getPathFromPath_1(aPath) {
        local filePathData = ::FilePathData.getInstance_0();
        local tempPath = aPath;
        if (!this.hasSchema_0()) {
            tempPath = this.abPathUtil.adjustStart_1(tempPath);
        } else {
            local beginIndex = ::jcall(tempPath, "indexOf_1", this.commonSeps.COLON);
            if ((beginIndex >= 0)) {
                beginIndex += (beginIndex != 2147483647 ? 1 : -4294967295);
                while (((::jcall(tempPath, "charAt_1", beginIndex) == this.abPathData.SEPARATORCHAR) || (::jcall(tempPath, "charAt_1", beginIndex) == filePathData.SEPARATORCHAR))) {
                    beginIndex += (beginIndex != 2147483647 ? 1 : -4294967295);
                    this.numberOfSeps += (this.numberOfSeps != 2147483647 ? 1 : -4294967295);
                    if ((this.numberOfSeps > 2)) {
                        throw ::Exception().jinit_Exception_1("Should Not Have More Than Two Seps");
                    }
                }
                tempPath = ::jcall(tempPath, "substring_2", beginIndex, ::jcall(tempPath, "length_0"));
            }
        }
        return tempPath;
    }
    

    function setName_1(name) {
        this.nameP = name;
    }
    

    function getName_0() {
        return this.nameP;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if (this.hasSchema_0()) {
            stringBuffer.append_1(this.schema);
            stringBuffer.append_1(::AbPath.staticGet_NETWORK_SEP());
        }
        stringBuffer.append_1(this.getPath_0());
        stringBuffer.append_1(this.nameP);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function toFileSystemString_0() {
        if (this.hasSchema_0()) {
            local filePathData = ::FilePathData.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.schema);
            stringBuffer.append_1(this.commonSeps.COLON);
            stringBuffer.append_1(filePathData.PATH_START);
            stringBuffer.append_1(::FilePathUtil.adjust_1(this.getPath_0()));
            stringBuffer.append_1(this.nameP);
            return ::jcall(stringBuffer, "toString_0");
        } else {
            return (::FilePathUtil.adjust_1(this.getPath_0()) + this.nameP);
        }
    }
    

    function getPath_0() {
        return this.path;
    }
    

    function setPath_1(path) {
        this.path = path;
    }
}


