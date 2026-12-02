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
// package org.allbinary.business.installer

::InitializeCloud <- class(::JObject) {
    static jclassname = "InitializeCloud";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_InitializeCloud() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_CLOUD() {
        if (!("InitializeCloud.CLOUD" in ::jstatic)) {
            ::jstatic["InitializeCloud.CLOUD"] <- null;
            ::jstatic["InitializeCloud.CLOUD"] <- "cloud/";
        }
        return ::jstatic["InitializeCloud.CLOUD"];
    }
    function staticSet_CLOUD(value) {
        ::jstatic["InitializeCloud.CLOUD"] <- value;
        return value;
    };
    function staticGet_CLOUD_UPDATE() {
        if (!("InitializeCloud.CLOUD_UPDATE" in ::jstatic)) {
            ::jstatic["InitializeCloud.CLOUD_UPDATE"] <- null;
            ::jstatic["InitializeCloud.CLOUD_UPDATE"] <- "cloudupdate/";
        }
        return ::jstatic["InitializeCloud.CLOUD_UPDATE"];
    }
    function staticSet_CLOUD_UPDATE(value) {
        ::jstatic["InitializeCloud.CLOUD_UPDATE"] <- value;
        return value;
    };
    

    function jinit_InitializeCloud_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitializeCloud();
        return this;
    }
    

    function initialize_5(cloud, overwriteNewer, overwriteAll, current, total) {
        try {
            if (::AbIOSystem.getInstance_0().isType_1("com.vobject.appengine.java.io")) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
                stringBuffer.append_1(cloud);
                stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().DATA_PATH);
                local path = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
                local realPath = ::AbPath().jinit_AbPath_2(::jcall(stringBuffer, "toString_0"), ::StringUtil.getInstance_0().EMPTY_STRING);
                local file = ::AbFile.createAbFileFromAbPath_1(path);
                local fileBasicArrayList = ::Directory.getInstance_0().search_2(file, true);
                local size = fileBasicArrayList.size_0();
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1("Searched: ");
                stringBuffer.append_1(path.toFileSystemString_0());
                stringBuffer.append_1(" BasicArrayList: ");
                stringBuffer.appendint_1(size);
                local portion = ::jint(::jint(size / total) + 1);
                local start = ::jint(portion * current);
                local end = ::jint(start + portion);
                if ((end > size)) {
                    end = size;
                }
                stringBuffer.append_1(" Section: ");
                stringBuffer.appendint_1(start);
                stringBuffer.append_1(" - ");
                stringBuffer.appendint_1(end);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "initialize()");
                local nextFile = null;
                for (local index = start; (index < end); index++) {
                    nextFile = fileBasicArrayList.get_1(index);
                    if (nextFile.isDirectory_0()) {
                    } else {
                        ::FileUtil.getInstance_0().copyToCloud_6(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll);
                    }
                }
                this.logUtil.putF_3("Copied Files To Cloud", this, "initialize()");
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Unable to copy installer files into cloud", this, "initialize()", e);
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
}


