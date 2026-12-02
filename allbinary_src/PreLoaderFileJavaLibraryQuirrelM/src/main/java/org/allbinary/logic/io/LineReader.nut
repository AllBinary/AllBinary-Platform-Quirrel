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

::LineReader <- class(::JObject) {
    static jclassname = "LineReader";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    fileName = null;
    string = null;
    index = 0;
    idFile = null;
    idData = null;

    function initFields_LineReader() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.fileName = null;
        this.string = null;
        this.index = 0;
        this.idFile = null;
        this.idData = null;
    }
    

    function jinit_LineReader_1(fileName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LineReader();
        try {
            local bytes = ::jnewarray(100000, 0);
            this.fileName = fileName;
            this.idFile = ::AbFileInputStream().jinit_AbFileInputStream_1(fileName);
            this.idFile.read_1(bytes);
            this.string = ::jnewstring(bytes);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(("File: " + fileName), this, "LineReader", e);
            {
            }
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function hasNext_0() {
        try {
            local nextIndex = ::jcall(this.string, "indexOf_2", ::CommonSeps.getInstance_0().NEW_LINE, this.index);
            if ((nextIndex == ::jint(-1))) {
                return false;
            }
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "hasNext", e);
            {
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function next_0() {
        try {
            local nextIndex = ::jcall(this.string, "indexOf_2", ::CommonSeps.getInstance_0().NEW_LINE, this.index);
            if ((nextIndex == ::jint(-1))) {
                throw ::Exception().jinit_Exception_1("next() should have been called first");
            }
            local temp = ::jcall(this.string, "substring_2", this.index, nextIndex);
            this.index = ::jint(nextIndex + 1);
            return temp;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "next", e);
            {
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
}


