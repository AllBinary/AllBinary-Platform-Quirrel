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
// package org.allbinary.input.automation.module.osgi

::InputAutomationNewBundleRunnable <- class(::JObject) {
    static jclassname = "InputAutomationNewBundleRunnable";
    static jpackage = "org.allbinary.input.automation.module.osgi";
    static jinterfaces = " RunnableInterface ";
    logUtil = null;
    commonStrings = null;
    inputAutomationBundleActivator = null;
    running = false;
    fileBasicArrayList = null;

    function initFields_InputAutomationNewBundleRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.running = false;
        ;
    }
    function staticGet_FILE() {
        if (!("InputAutomationNewBundleRunnable.FILE" in ::jstatic)) {
            ::jstatic["InputAutomationNewBundleRunnable.FILE"] <- null;
            ::jstatic["InputAutomationNewBundleRunnable.FILE"] <- "file:";
        }
        return ::jstatic["InputAutomationNewBundleRunnable.FILE"];
    }
    function staticSet_FILE(value) {
        ::jstatic["InputAutomationNewBundleRunnable.FILE"] <- value;
        return value;
    };
    function staticGet_JAR_DIR_PROP() {
        if (!("InputAutomationNewBundleRunnable.JAR_DIR_PROP" in ::jstatic)) {
            ::jstatic["InputAutomationNewBundleRunnable.JAR_DIR_PROP"] <- null;
            ::jstatic["InputAutomationNewBundleRunnable.JAR_DIR_PROP"] <- "org.knopflerfish.gosg.jars";
        }
        return ::jstatic["InputAutomationNewBundleRunnable.JAR_DIR_PROP"];
    }
    function staticSet_JAR_DIR_PROP(value) {
        ::jstatic["InputAutomationNewBundleRunnable.JAR_DIR_PROP"] <- value;
        return value;
    };
    function staticGet_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH() {
        if (!("InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH" in ::jstatic)) {
            ::jstatic["InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH"] <- null;
            ::jstatic["InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH"] <- "ia/auto";
        }
        return ::jstatic["InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH"];
    }
    function staticSet_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH(value) {
        ::jstatic["InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH"] <- value;
        return value;
    };
    function staticGet_MODULES_START_LEVEL() {
        if (!("InputAutomationNewBundleRunnable.MODULES_START_LEVEL" in ::jstatic)) {
            ::jstatic["InputAutomationNewBundleRunnable.MODULES_START_LEVEL"] <- 0;
            ::jstatic["InputAutomationNewBundleRunnable.MODULES_START_LEVEL"] <- 8;
        }
        return ::jstatic["InputAutomationNewBundleRunnable.MODULES_START_LEVEL"];
    }
    function staticSet_MODULES_START_LEVEL(value) {
        ::jstatic["InputAutomationNewBundleRunnable.MODULES_START_LEVEL"] <- value;
        return value;
    };
    

    function jinit_InputAutomationNewBundleRunnable_1(inputAutomationBundleActivator) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationNewBundleRunnable();
        this.inputAutomationBundleActivator = inputAutomationBundleActivator;
        this.fileBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function setThread_1(thread) {
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function updateModules_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "updateModules");
        local list = this.findNewModules_0();
        local size = list.size_0();
        local bundle = null;
        for (local index = 0; (index < size); index++) {
            bundle = this.install_1(list.get_1(index));
            if ((bundle != null)) {
                bundle.start_1(::InputAutomationNewBundleRunnable.staticGet_MODULES_START_LEVEL());
            }
        }
    }
    

    function getAllJarSymbolicNameHashMap_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "getAllJarSymbolicNameHashMap");
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local jarFileBasicArrayList = this.getJarModuleFileBasicArrayList_0();
        this.logUtil.putF_3(("Jar Module Files: " + ::jstr(jarFileBasicArrayList)), this, "getAllJarSymbolicNameHashMap");
        local size = jarFileBasicArrayList.size_0();
        local file = null;
        for (local index = 0; (index < size); index++) {
            file = jarFileBasicArrayList.get_1(index);
            if (!file.isDirectory_0()) {
                local fileInputStream = ::FileInputStream().jinit_FileInputStream_1(file);
                local jarInputStream = ::JarInputStream().jinit_JarInputStream_1(fileInputStream);
                local manifest = jarInputStream.getManifest_0();
                if ((manifest == null)) {
                } else {
                    local symbolicName = manifest.getMainAttributes_0().getValue_1(::Constants.staticGet_BUNDLE_SYMBOLICNAME());
                    if ((symbolicName != null)) {
                        hashMap.put_2(symbolicName, ::URL().jinit_URL_1((::InputAutomationNewBundleRunnable.staticGet_FILE() + file.getAbsolutePath_0())));
                    }
                }
            }
        }
        return hashMap;
    }
    

    function getJarModuleFileBasicArrayList_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "getJarModuleFileBasicArrayList");
        local baseJarPath = ::System.getProperty_1(::InputAutomationNewBundleRunnable.staticGet_JAR_DIR_PROP());
        if (::jcall(baseJarPath, "startsWith_1", ::InputAutomationNewBundleRunnable.staticGet_FILE())) {
            baseJarPath = ::jcall(baseJarPath, "substring_1", ::jcall(::InputAutomationNewBundleRunnable.staticGet_FILE(), "length_0"));
        }
        local jarFileFilter = ::BasicFileFilterUtil.getInstance_1(".jar");
        local path = (baseJarPath + ::InputAutomationNewBundleRunnable.staticGet_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH());
        this.logUtil.putF_3(("Path: " + path), this, "getJarModuleFileBasicArrayList");
        local file = ::File().jinit_File_1(path);
        this.logUtil.putF_3(((("File: " + file.getAbsolutePath_0()) + " isDirectory: ") + ::jstr(file.isDirectory_0())), this, "getJarModuleFileBasicArrayList");
        return ::SubDirectory.getInstance_0().search_2(jarFileFilter, ::FileWrapperUtil.wrapFile_1(file));
    }
    

    function getInstalledJarSymbolicNameBasicArrayList_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "getInstalledJarSymbolicNameBasicArrayList");
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local bundleContext = ::InputAutomationBundleActivator.getBundleContext_0();
        local bundleArray = bundleContext.getBundles_0();
        if ((bundleArray != null)) {
            this.logUtil.putF_3(("bundleArray: " + ::jstr(bundleArray.len())), this, "getInputAutomationModuleServices");
            for (local index = 0; (index < bundleArray.len()); index++) {
                local bundle = bundleArray[index];
                vector.add_1(bundle.getSymbolicName_0());
            }
        }
        return vector;
    }
    

    function isInstalled_1(symbolicName) {
        this.logUtil.putF_3((::CommonLabels.getInstance_0().START + symbolicName), this, "isInstalled");
        local list = this.getInstalledJarSymbolicNameBasicArrayList_0();
        local size = list.size_0();
        local nextSymbolicName = null;
        for (local index = 0; (index < size); index++) {
            nextSymbolicName = list.get_1(index);
            if ((::jcall(nextSymbolicName, "compareTo_1", symbolicName) == 0)) {
                return true;
            }
        }
        return false;
    }
    

    function findNewModules_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "findNewModules");
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local hashMap = this.getAllJarSymbolicNameHashMap_0();
        this.logUtil.putF_3(("All: " + ::jstr(hashMap)), this, "findNewModules");
        local set = hashMap.keySet_0();
        local symbolicNameArray = set.toArray_0();
        local size = symbolicNameArray.len();
        for (local index = 0; (index < size); index++) {
            local symbolicName = symbolicNameArray[index];
            if (!this.isInstalled_1(symbolicName)) {
                vector.add_1(hashMap.get_1(symbolicName));
            }
        }
        return vector;
    }
    

    function install_1(url) {
        this.logUtil.putF_3((::CommonLabels.getInstance_0().START + ::jstr(url)), this, "install");
        local bundleContext = ::InputAutomationBundleActivator.getBundleContext_0();
        return bundleContext.installBundle_1(::jcall(url, "toString_0"));
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning_1(true);
            local timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1000);
            while (this.isRunning_0()) {
                timeHelper.setStartTimeTNT_0();
                this.logUtil.putF_3((::CommonLabels.getInstance_0().ELAPSED + ::jstr(timeHelper.getElapsedTNT_0())), this, this.commonStrings.RUN);
                this.updateModules_0();
                break;
            }
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


