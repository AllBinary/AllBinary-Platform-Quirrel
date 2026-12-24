/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.java.runtime.process.git

//Do not use this instead just skip target, build, Application paths.
::GitProcessHelper <- class(::JObject) {
    static jclassname = "GitProcessHelper";
    static jpackage = "org.allbinary.java.runtime.process.git";
    static jinterfaces = " ";
    static jclinitstate = [0, "GitProcessHelper"];
    trackedStrings = null;

    function initFields_GitProcessHelper() {
        this.trackedStrings = ::TrackedStrings.getInstance_0();
    }
    function staticGet_instance() {
        if (::GitProcessHelper.jclinitstate[0] != 3) {
            ::jclinit(::GitProcessHelper);
            if (!("GitProcessHelper.instance" in ::jstatic)) {
                ::jstatic["GitProcessHelper.instance"] <- null;
                ::jstatic["GitProcessHelper.instance"] <- ::GitProcessHelper().jinit_GitProcessHelper_0();
            }
        }
        return ::jstatic["GitProcessHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::GitProcessHelper.jclinitstate[0] != 3) ::jclinit(::GitProcessHelper);
        ::jstatic["GitProcessHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GitProcessHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GitProcessHelper.staticGet_instance();
    }
    

    function jinit_GitProcessHelper_0() {
        if (::GitProcessHelper.jclinitstate[0] != 3) ::jclinit(::GitProcessHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GitProcessHelper();
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local THIS_IS_SLOW = "This is slow consider path exclusion instead";
        logUtil.putF_3(THIS_IS_SLOW, this, commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function trackedFiles_2(rootAsString, pathspec) {
        return this.trackedFiles_3(rootAsString, pathspec, ".java");
    }
    

    function trackedFiles_3(rootAsString, pathspec, suffix) {
        local process = ::ProcessBuilder().jinit_ProcessBuilder_7(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, rootAsString, this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, this.trackedStrings.PATHSPEC_SEPARATOR, pathspec).redirectError_1(::ProcessBuilder.staticGet_Redirect().INHERIT).start_0();
        local output = process.getInputStream_0().readAllBytes_0();
        local exitCode = process.waitFor_0();
        if ((exitCode != 0)) {
            throw ::IllegalStateException().jinit_IllegalStateException_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("git ls-files failed for ").append_1(rootAsString).append_1(" with exit code ").appendint_1(exitCode), "toString_0"));
        }
        local files = ::ArrayList().jinit_ArrayList_0();
        local start = 0;
        local relativePath = null;
        for (local index = 0; (index < output.len()); index++) {
            if ((::jint(output[index]) == 0)) {
                relativePath = ::jnewstring(output, start, ::jint(index - start), ::StandardCharsets.staticGet_UTF_8());
                if (::jcall(relativePath, "endsWith_1", suffix)) {
                    files.add_1(relativePath);
                }
                start = ::jint(index + 1);
            }
        }
        return files;
    }
    

    function isTracked_1(file) {
        try {
            local nativeFile = ::AbFileNativeUtil.get_1(file);
            local parentFile = nativeFile.getParentFile_0();
            local process = ::ProcessBuilder().jinit_ProcessBuilder_7(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, parentFile.getPath_0(), this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.ERROR_UNMATCH_OPTION, this.trackedStrings.PATHSPEC_SEPARATOR, ::jcall(nativeFile, "getName_0")).redirectErrorStream_1(true).start_0();
            process.getInputStream_0().readAllBytes_0();
            return (process.waitFor_0() == 0);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
}


