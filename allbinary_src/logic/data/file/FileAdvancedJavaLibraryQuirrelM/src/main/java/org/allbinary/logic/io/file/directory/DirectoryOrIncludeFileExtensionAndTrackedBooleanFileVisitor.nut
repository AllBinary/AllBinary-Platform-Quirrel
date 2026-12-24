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
// package org.allbinary.logic.io.file.directory

::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor <- class(::IncludeFileExtensionsBooleanFileVisitor) {
    static jclassname = "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor";
    static jpackage = "org.allbinary.logic.io.file.directory";
    static jinterfaces = " ";
    trackedStrings = null;
    gitProcessHelper = null;
    includesString = null;

    function initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor() {
        this.trackedStrings = ::TrackedStrings.getInstance_0();
        this.gitProcessHelper = ::GitProcessHelper.getInstance_0();
        ;
    }
    

    function jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(filterStringBasicArrayList) {
        ::IncludeFileExtensionsBooleanFileVisitor.jinit_IncludeFileExtensionsBooleanFileVisitor_1.call(this, filterStringBasicArrayList);
        this.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
        this.includesString = null;
        return this;
    }
    

    function jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2(filterStringBasicArrayList, includesString) {
        ::IncludeFileExtensionsBooleanFileVisitor.jinit_IncludeFileExtensionsBooleanFileVisitor_1.call(this, filterStringBasicArrayList);
        this.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
        this.includesString = includesString;
        return this;
    }
    

    function visit_1(file) {
        if (file.isDirectory_0()) {
            return true;
        }
        if (((this.includesString == null) || (::jcall(file.getAbsolutePath_0(), "indexOf_1", this.includesString) >= 0))) {
            return ::IncludeFileExtensionsBooleanFileVisitor.visit_1.call(this, file);
        } else {
            return false;
        }
    }
    

    function visit_2(file, fileNameString) {
        local filePath = file.getPath_0();
        if (::IncludeFileExtensionsBooleanFileVisitor.visit_2.call(this, file, fileNameString)) {
            if (!(((::jcall(filePath, "contains_1", this.trackedStrings.APPLICATION) || ::jcall(filePath, "contains_1", this.trackedStrings.APP)) || ::jcall(filePath, "contains_1", this.trackedStrings.HTML_TEMP)))) {
                if (!((::jcall(filePath, "contains_1", this.trackedStrings.TARGET_PATH_WINDOWS) || ::jcall(filePath, "contains_1", this.trackedStrings.TARGET_PATH_UNIX)))) {
                    if (this.gitProcessHelper.isTracked_1(file)) {
                        return true;
                    } else {
                    }
                } else {
                }
            } else {
            }
        }
        return false;
    }
    

    function main_1(args) {
        local commonFileStrings = ::CommonDataFileStrings.getInstance_0();
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        list.add_1(commonFileStrings.JAVA);
        local filePath = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java";
        local result = ::junbox(::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(list).visit_1(::AbFile.createAbFileFromRawPath_1(filePath)));
        ::System.staticGet_out().println_1(((filePath + " is Tracked: ") + ::jstr(result)));
    }
}


