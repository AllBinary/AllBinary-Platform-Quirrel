// Generated Code Do Not Modify
// package org.allbinary.configuration

::ApplicationConfiguration <- class(::JObject) {
    static jclassname = "ApplicationConfiguration";
    static jpackage = "org.allbinary.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "ApplicationConfiguration"];
    logUtil = null;
    fullscreen = false;
    showTitleBar = false;
    progressBarView = false;
    FILE = null;

    function initFields_ApplicationConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.fullscreen = true;
        this.showTitleBar = false;
        this.progressBarView = false;
        this.FILE = "ReloadConfiguration.dat";
    }
    function staticGet_instance() {
        if (::ApplicationConfiguration.jclinitstate[0] != 3) {
            ::jclinit(::ApplicationConfiguration);
            if (!("ApplicationConfiguration.instance" in ::jstatic)) {
                ::jstatic["ApplicationConfiguration.instance"] <- null;
                ::jstatic["ApplicationConfiguration.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["ApplicationConfiguration.instance"];
    }
    function staticSet_instance(value) {
        if (::ApplicationConfiguration.jclinitstate[0] != 3) ::jclinit(::ApplicationConfiguration);
        ::jstatic["ApplicationConfiguration.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ApplicationConfiguration, ["instance"]);
    }
    

    function getInstance_0() {
        if (::ApplicationConfiguration.jclinitstate[0] != 3) ::jclinit(::ApplicationConfiguration);
        if ((::ApplicationConfiguration.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::ApplicationConfiguration.staticSet_instance(::ApplicationConfiguration().jinit_ApplicationConfiguration_0());
        }
        return ::ApplicationConfiguration.staticGet_instance();
    }
    

    function jinit_ApplicationConfiguration_0() {
        if (::ApplicationConfiguration.jclinitstate[0] != 3) ::jclinit(::ApplicationConfiguration);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ApplicationConfiguration();
        try {
            if (::FileFactory.getInstance_0().isFile_1(this.FILE)) {
                this.read_0();
            } else {
                this.write_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function read_0() {
        local fileInputStreamFactory = ::FileStreamFactory.getInstance_0();
        local fileInputStream = fileInputStreamFactory.getFileInputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, this.FILE);
        local dataInputStream = ::AbDataInputStream().jinit_AbDataInputStream_1(fileInputStream);
        local fullScreen = dataInputStream.readInt_0();
        if ((fullScreen == 0)) {
            this.setFullscreen_1(false);
        } else if ((fullScreen == 1)) {
            this.setFullscreen_1(true);
        } else {
            throw ::Exception().jinit_Exception_1("Invalid FullScreen ActivityConfiguration");
        }
        local progressBarView = dataInputStream.readInt_0();
        if ((progressBarView == 0)) {
            this.setProgressBarView_1(false);
        } else if ((progressBarView == 1)) {
            this.setProgressBarView_1(true);
        } else {
            throw ::Exception().jinit_Exception_1("Invalid ProgressBarView ActivityConfiguration");
        }
        local showTitleBar = dataInputStream.readInt_0();
        if ((showTitleBar == 0)) {
            this.setShowTitleBar_1(false);
        } else if ((showTitleBar == 1)) {
            this.setShowTitleBar_1(true);
        } else {
            throw ::Exception().jinit_Exception_1("Invalid ShowTitleBar ActivityConfiguration");
        }
        this.logUtil.putF_3(("Read Configuration: " + this.toString_0()), this, "read");
    }
    

    function write_0() {
        local closeable = ::NullCloseable.staticGet_NULL_CLOSEABLE();
        local jthrown1 = null;
        try {
            try {
            this.logUtil.putF_3(("Write Configuration: " + this.toString_0()), this, "write");
            local fileInputStreamFactory = ::FileStreamFactory.getInstance_0();
            local fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, this.FILE);
            local dataOutputStream = ::AbDataOutputStream().jinit_AbDataOutputStream_1(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isFullscreen_0()) {
                dataOutputStream.writeInt_1(1);
            } else {
                dataOutputStream.writeInt_1(0);
            }
            if (this.isProgressBarView_0()) {
                dataOutputStream.writeInt_1(1);
            } else {
                dataOutputStream.writeInt_1(0);
            }
            if (this.isShowTitleBar_0()) {
                dataOutputStream.writeInt_1(1);
            } else {
                dataOutputStream.writeInt_1(0);
            }
            dataOutputStream.flush_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            ::StreamUtil.getInstance_0().close_1(closeable);
        if (jthrown1 != null) throw jthrown1;
    }
    

    function update_1(gameFeature) {
        if ((gameFeature == ::MainFeatureFactory.getInstance_0().FULL_SCREEN)) {
            local features = ::Features.getInstance_0();
            if (features.isFeature_1(gameFeature)) {
                if (!this.isFullscreen_0()) {
                    this.setFullscreen_1(true);
                    this.write_0();
                }
            } else {
                if (this.isFullscreen_0()) {
                    this.setFullscreen_1(false);
                    this.write_0();
                }
            }
        }
    }
    

    function setFullscreen_1(fullscreen) {
        this.fullscreen = fullscreen;
    }
    

    function isFullscreen_0() {
        return this.fullscreen;
    }
    

    function setShowTitleBar_1(showTitleBar) {
        this.showTitleBar = showTitleBar;
    }
    

    function isShowTitleBar_0() {
        return this.showTitleBar;
    }
    

    function setProgressBarView_1(progressBarView) {
        this.progressBarView = progressBarView;
    }
    

    function isProgressBarView_0() {
        return this.progressBarView;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("isFullscreen: ");
        stringBuffer.appendboolean_1(this.isFullscreen_0());
        stringBuffer.append_1(" isProgressBarView: ");
        stringBuffer.appendboolean_1(this.isProgressBarView_0());
        stringBuffer.append_1(" isShowTitleBar: ");
        stringBuffer.appendboolean_1(this.isShowTitleBar_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


