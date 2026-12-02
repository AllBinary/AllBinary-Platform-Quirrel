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

::SmallInsert <- class(::JObject) {
    static jclassname = "SmallInsert";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    fileName = null;
    string = null;

    function initFields_SmallInsert() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_SmallInsert_1(fileName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SmallInsert();
        this.fileName = fileName;
        this.string = ::AbFileSystem.getInstance_0().readAsString_1(fileName);
        return this;
    }
    

    function atBeginning_1(text) {
        try {
            local idFile = ::FileOutputStream().jinit_FileOutputStream_1(this.fileName);
            local idOutData = ::DataOutputStream().jinit_DataOutputStream_1(idFile);
            idOutData.writeBytes_1((text + this.string));
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insertAtBeginning", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function after_2(text, after) {
        try {
            local index = ::jcall(this.string, "indexOf_1", after);
            if ((index < 0)) {
                ::System.staticGet_out().println_1(((("No such start: " + after) + " in: ") + this.string));
                return false;
            }
            index = ::jint(index + ::jcall(after, "length_0"));
            local start = ::jcall(this.string, "substring_2", 0, index);
            local end = ::jcall(this.string, "substring_2", ::jint(index + 1), ::jcall(this.string, "length_0"));
            local idFile = ::FileOutputStream().jinit_FileOutputStream_1(this.fileName);
            local idOutData = ::DataOutputStream().jinit_DataOutputStream_1(idFile);
            idOutData.writeBytes_1(((start + text) + end));
            idOutData.close_0();
            idFile.close_0();
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "after", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function atEnd_1(text) {
        try {
            local idFile = ::FileOutputStream().jinit_FileOutputStream_1(this.fileName);
            local idOutData = ::DataOutputStream().jinit_DataOutputStream_1(idFile);
            idOutData.writeBytes_1((this.string + text));
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insertAtEnd", e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
}


