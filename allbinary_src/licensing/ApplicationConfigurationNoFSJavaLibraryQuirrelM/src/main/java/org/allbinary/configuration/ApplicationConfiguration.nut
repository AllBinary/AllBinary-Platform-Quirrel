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

    function initFields_ApplicationConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.fullscreen = true;
        this.showTitleBar = false;
        this.progressBarView = false;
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
            this.read_0();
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
        this.setFullscreen_1(true);
        this.setProgressBarView_1(false);
        this.setShowTitleBar_1(false);
        this.logUtil.putF_3(("Read Configuration: " + this.toString_0()), this, "read");
    }
    

    function write_0() {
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


