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
// package org.allbinary.logic.communication.http.file.upload

::AbFileItem <- class(::JObject) {
    static jclassname = "AbFileItem";
    static jpackage = "org.allbinary.logic.communication.http.file.upload";
    static jinterfaces = " FileItem ";
    logUtil = null;
    commonStrings = null;
    name = null;
    fieldName = null;
    byteArray = null;

    function initFields_AbFileItem() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_AbFileItem_3(name, fieldName, byteArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbFileItem();
        this.name = name;
        this.fieldName = fieldName;
        this.byteArray = byteArray;
        return this;
    }
    

    function getInputStream_0() {
        throw ::IOException().jinit_IOException_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function getContentType_0() {
        return null;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function isInMemory_0() {
        return true;
    }
    

    function getSize_0() {
        return this.byteArray.len();
    }
    

    function get_0() {
        return this.byteArray;
    }
    

    function getString_1(encoding) {
        return ::jnewstring(this.byteArray, encoding);
    }
    

    function getString_0() {
        try {
            return ::FileItemUtil.getInstance_0().getString_1(this.byteArray);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getString", e);
            }
            return ::StringUtil.getInstance_0().EMPTY_STRING;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: File
    function write_1(file) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    // jquirrel overload: AbFile
    // Quirrel: write_1 (file) left out: Java overloads with the same arity and the same body as the write_1 above (Quirrel rejects a duplicate class member)
    

    function delete_0() {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, "delete()");
    }
    

    function getFieldName_0() {
        return this.fieldName;
    }
    

    function setFieldName_1(name) {
        this.fieldName = name;
    }
    

    function isFormField_0() {
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.fieldName)) {
            return false;
        } else {
            return true;
        }
    }
    

    function setFormField_1(state) {
    }
    

    function getOutputStream_0() {
        throw ::IOException().jinit_IOException_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function getHeaders_0() {
        throw ::RuntimeException().jinit_RuntimeException_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function setHeaders_1(fih) {
        throw ::RuntimeException().jinit_RuntimeException_1(this.commonStrings.NOT_IMPLEMENTED);
    }
}


