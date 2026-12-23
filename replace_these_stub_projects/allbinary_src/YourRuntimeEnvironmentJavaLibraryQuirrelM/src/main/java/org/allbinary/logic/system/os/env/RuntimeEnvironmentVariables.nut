// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.env

::RuntimeEnvironmentVariables <- class(::JObject) {
    static jclassname = "RuntimeEnvironmentVariables";
    static jpackage = "org.allbinary.logic.system.os.env";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;

    function initFields_RuntimeEnvironmentVariables() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_RuntimeEnvironmentVariables_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RuntimeEnvironmentVariables();
        return this;
    }
    

    function getTest1_0() {
        return ::System.getProperty_1("java.java.home");
    }
    

    function getVariable_1(var) {
        local environmentVariables = this.get_0();
        return environmentVariables.getProperty_1(var);
    }
    

    function get_0() {
        try {
            local process = null;
            local environmentVariables = ::Properties().jinit_Properties_0();
            local operatingSystemInterface = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
            local osName = ::jcall(operatingSystemInterface, "getName_0");
            local linuxCommand = "env";
            local windowsCommand = "cmd.exe /c set";
            local solarisCommand = linuxCommand;
            local operatingSystems = ::OperatingSystems.getInstance_0();
            if ((::jcall(osName, "compareTo_1", operatingSystems.LINUX) == 0)) {
                process = ::Runtime.getRuntime_0().exec_1(linuxCommand);
            } else if ((::jcall(osName, "indexOf_1", operatingSystems.WINDOWS) >= 0)) {
                process = ::Runtime.getRuntime_0().exec_1(windowsCommand);
            } else if ((::jcall(osName, "compareTo_1", operatingSystems.SOLARIS) == 0)) {
                process = ::Runtime.getRuntime_0().exec_1(solarisCommand);
            } else {
                throw ::Exception().jinit_Exception_0();
            }
            local processInputStreamReader = ::InputStreamReader().jinit_InputStreamReader_1(process.getInputStream_0());
            local bufferedReader = ::BufferedReader().jinit_BufferedReader_1(processInputStreamReader);
            local keyValuePair = null;
            while (true) {
                let jloopTestN71933 = (((function() { local jassign = bufferedReader.readLine_0(); keyValuePair = jassign; return jassign; }).call(this)) != null);
                if (!jloopTestN71933) break;
                local index = ::jcall(keyValuePair, "indexOf_1", '=');
                local key = ::jcall(keyValuePair, "substring_2", 0, index);
                local value = ::jcall(keyValuePair, "substring_1", ::jint(index + 1));
                environmentVariables.put_2(key, value);
            }
            return environmentVariables;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "get()", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getTempDir_0() {
        try {
            return ::System.getProperty_1("java.io.tmpdir");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getTempDir()", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getLibraryPath_0() {
        try {
            return ::System.getProperty_1("java.library.path");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getLibraryPath()", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function getClassPath_0() {
        try {
            return ::System.getProperty_1("java.class.path");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getClassPath()", e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function updateLibraryPath_1(libPath) {
        try {
            local existingPath = this.getLibraryPath_0();
            ::System.setProperty_2("java.library.path", ((libPath + ":") + existingPath));
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "updateLibraryPath()", e);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getUserHome_0() {
        try {
            return ::System.getProperty_1("user.home");
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getUserHome()", e);
            }
            return null;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function getUserDir_0() {
        try {
            return ::System.getProperty_1("user.dir");
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getUserDir()", e);
            }
            return null;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function set_0() {
        try {
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "get()", e);
            }
            } else {
                throw jcaught7;
            }
        }
    }
    

    function setVariable_2(var, val) {
        try {
            local process = null;
            local operatingSystemInterface = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
            local operatingSystems = ::OperatingSystems.getInstance_0();
            local osName = ::jcall(operatingSystemInterface, "getName_0");
            local windowsCommand = ((("cmd.exe /c set" + var) + "=") + val);
            if ((::jcall(osName, "compareTo_1", operatingSystems.LINUX) == 0)) {
                throw ::Exception().jinit_Exception_0();
            } else if ((::jcall(osName, "indexOf_1", operatingSystems.WINDOWS) >= 0)) {
                process = ::Runtime.getRuntime_0().exec_1(windowsCommand);
            } else if ((::jcall(osName, "compareTo_1", operatingSystems.SOLARIS) == 0)) {
                throw ::Exception().jinit_Exception_0();
            } else {
                throw ::Exception().jinit_Exception_0();
            }
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setVariable()", e);
            }
            } else {
                throw jcaught8;
            }
        }
    }
}


