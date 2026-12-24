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
// package org.allbinary.business.backup

::BlisketBackupFactory <- class(::JObject) {
    static jclassname = "BlisketBackupFactory";
    static jpackage = "org.allbinary.business.backup";
    static jinterfaces = " ";
    static jclinitstate = [0, "BlisketBackupFactory"];
    logUtil = null;
    stringUtil = null;
    commonStrings = null;
    directory = null;

    function initFields_BlisketBackupFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.directory = ::Directory.getInstance_0();
    }

    function jinit_BlisketBackupFactory_0() {
        if (::BlisketBackupFactory.jclinitstate[0] != 3) ::jclinit(::BlisketBackupFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BlisketBackupFactory();
        return this;
    }
    function staticGet_instance() {
        if (::BlisketBackupFactory.jclinitstate[0] != 3) {
            ::jclinit(::BlisketBackupFactory);
            if (!("BlisketBackupFactory.instance" in ::jstatic)) {
                ::jstatic["BlisketBackupFactory.instance"] <- null;
                ::jstatic["BlisketBackupFactory.instance"] <- ::BlisketBackupFactory().jinit_BlisketBackupFactory_0();
            }
        }
        return ::jstatic["BlisketBackupFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BlisketBackupFactory.jclinitstate[0] != 3) ::jclinit(::BlisketBackupFactory);
        ::jstatic["BlisketBackupFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BlisketBackupFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BlisketBackupFactory.staticGet_instance();
    }
    

    function getFileBasicArrayList_1(pathString) {
        local path = ::AbPath().jinit_AbPath_2(pathString, this.stringUtil.EMPTY_STRING);
        local file = ::AbFile.createAbFileFromAbPath_1(path);
        return this.directory.search_2(file, true);
    }
    

    function backup_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "backup()");
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
            stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().BACKUP_PATH);
            local backupPath = ::jcall(stringBuffer, "toString_0");
            local path = ::AbPath().jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            local fileBasicArrayList = this.getFileBasicArrayList_1(backupPath);
            this.backup_2(fileBasicArrayList, (path.toFileSystemString_0() + "backup.zip"));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function backupViews_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "backupViews()");
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
            stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().BACKUP_PATH);
            local backupPath = ::jcall(stringBuffer, "toString_0");
            local path = ::AbPath().jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            local fileBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local storeFrontsEntity = ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0();
            local storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames_0();
            local size = storeFrontNamesBasicArrayList.size_0();
            local nextStore = null;
            local viewsPath = null;
            for (local index = 0; (index < size); index++) {
                nextStore = storeFrontNamesBasicArrayList.get_1(index);
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
                stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().VIEWS_PATH);
                stringBuffer.append_1(nextStore);
                viewsPath = ::jcall(stringBuffer, "toString_0");
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1("Backup Store Views: ");
                stringBuffer.append_1(nextStore);
                stringBuffer.append_1(" from: ");
                stringBuffer.append_1(viewsPath);
                ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, "backupViews()");
                fileBasicArrayList.addAllList_1(this.getFileBasicArrayList_1(viewsPath));
            }
            this.backup_2(fileBasicArrayList, (path.toFileSystemString_0() + "backupViews.zip"));
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backupViews()", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function backupResources_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "backupResources()");
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
            stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().BACKUP_PATH);
            local backupPath = ::jcall(stringBuffer, "toString_0");
            local path = ::AbPath().jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            local fileBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local storeFrontsEntity = ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0();
            local storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames_0();
            local size = storeFrontNamesBasicArrayList.size_0();
            local nextStore = null;
            local storeFrontInterface = null;
            local resourcesPath = null;
            for (local index = 0; (index < size); index++) {
                nextStore = storeFrontNamesBasicArrayList.get_1(index);
                storeFrontInterface = storeFrontsEntity.getStoreFrontInterface_1(nextStore);
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
                stringBuffer.append_1(storeFrontInterface.getCurrentHostNamePath_0());
                stringBuffer.append_1(storeFrontInterface.getCategoryPath_0());
                resourcesPath = ::jcall(stringBuffer, "toString_0");
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1("Backup Store Resrouces: ");
                stringBuffer.append_1(nextStore);
                stringBuffer.append_1(" from: ");
                stringBuffer.append_1(resourcesPath);
                ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, "backupResources()");
                fileBasicArrayList.addAllList_1(this.getFileBasicArrayList_1(resourcesPath));
            }
            this.backup_2(fileBasicArrayList, (path.toFileSystemString_0() + "backupResources.zip"));
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backupResources()", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function backupJsps_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "backupJsps()");
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
            stringBuffer.append_1(::PATH_GLOBALS.getInstance_0().BACKUP_PATH);
            local backupPath = ::jcall(stringBuffer, "toString_0");
            local path = ::AbPath().jinit_AbPath_2(backupPath, this.stringUtil.EMPTY_STRING);
            local fileBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local storeFrontsEntity = ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0();
            local storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames_0();
            local size = storeFrontNamesBasicArrayList.size_0();
            local nextStore = null;
            for (local index = 0; (index < size); index++) {
                nextStore = storeFrontNamesBasicArrayList.get_1(index);
                ::PreLogUtil.put_3(("Backup Store Jsps: " + nextStore), this, "backupJsps()");
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
                stringBuffer.append_1(nextStore);
                fileBasicArrayList.addAllList_1(this.getFileBasicArrayList_1(::jcall(stringBuffer, "toString_0")));
            }
            this.backup_2(fileBasicArrayList, (path.toFileSystemString_0() + "backupJsps.zip"));
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backupJsps()", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function backup_2(fileBasicArrayList, zipFile) {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1("ZipFile: ");
            stringBuffer.append_1(zipFile);
            stringBuffer.append_1(" BasicArrayList: ");
            stringBuffer.appendint_1(fileBasicArrayList.size_0());
            ::PreLogUtil.put_3(("Creating Backup Zip File: " + ::jcall(stringBuffer, "toString_0")), this, "backup()");
            ::ZipFileUtil.getInstance_0().create_2(zipFile, fileBasicArrayList);
            this.logUtil.putF_3("Created Backup Zip File", this, "backup()");
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            } else {
                throw jcaught4;
            }
        }
    }
}


