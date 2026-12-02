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

::SmallDelete <- class(::JObject) {
    static jclassname = "SmallDelete";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    fileName = null;
    string = null;

    function initFields_SmallDelete() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_SmallDelete_1(fileName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SmallDelete();
        this.fileName = fileName;
        this.string = ::AbFileSystem.getInstance_0().readAsString_1(fileName);
        return this;
    }
    

    function deleteAtStart_2(start, end) {
        try {
            local beginIndex = 0;
            local endIndex = 0;
            beginIndex = ::jcall(this.string, "indexOf_1", start);
            endIndex = ::jcall(this.string, "indexOf_1", end);
            if ((((((endIndex > beginIndex) && (beginIndex >= 0)) && (endIndex >= 0)) && (beginIndex < 10)) && (endIndex < 525))) {
                local text = ::jcall(this.string, "substring_2", endIndex, ::jcall(this.string, "length_0"));
                local idFile = ::FileOutputStream().jinit_FileOutputStream_1(this.fileName);
                local idOutData = ::DataOutputStream().jinit_DataOutputStream_1(idFile);
                idOutData.writeBytes_1(text);
                return true;
            }
            return false;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "deleteAtStart", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function deleteBetween_3(start, end, newText) {
        try {
            local beginIndex = 0;
            local endIndex = 0;
            beginIndex = ::jcall(this.string, "indexOf_1", start);
            endIndex = ::jcall(this.string, "indexOf_1", end);
            if ((((((endIndex > beginIndex) && (beginIndex >= 0)) && (endIndex >= 0)) && (beginIndex < 50)) && (endIndex < 425))) {
                local newStart = ::jcall(this.string, "substring_2", 0, beginIndex);
                local text = ::jcall(this.string, "substring_2", ::jint(endIndex + ::jcall(end, "length_0")), ::jcall(this.string, "length_0"));
                local idFile = ::FileOutputStream().jinit_FileOutputStream_1(this.fileName);
                local idOutData = ::DataOutputStream().jinit_DataOutputStream_1(idFile);
                idOutData.writeBytes_1(((newStart + newText) + text));
                return true;
            }
            return false;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().IDLOGGING)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "deleteAtStart", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
}


