// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::BaseAdaptiveQuality <- class(::JObject) {
    static jclassname = "BaseAdaptiveQuality";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    QUALITY = null;
    CACHED = null;
    START_METHOD = null;
    MEASURED = null;
    SCENE = null;
    DEMO = null;
    AVERAGE_MS = null;
    TARGET_MS = null;
    LATE_PERCENT = null;
    STABLE = null;
    NEXT_LAUNCH = null;
    MEASURE_METHOD = null;
    sampler = null;
    source = null;
    tag = null;
    saved = 0;
    qualityLevel = 0;
    reportedStable = false;
    lastScene = 0;
    pendingLegacy = false;

    function initFields_BaseAdaptiveQuality() {
        this.QUALITY = " quality=";
        this.CACHED = " cached=";
        this.START_METHOD = "start";
        this.MEASURED = " measured=";
        this.SCENE = " scene=";
        this.DEMO = "demo";
        this.AVERAGE_MS = " averageMs=";
        this.TARGET_MS = " targetMs=";
        this.LATE_PERCENT = " latePercent=";
        this.STABLE = " stable=";
        this.NEXT_LAUNCH = " nextLaunch=";
        this.MEASURE_METHOD = "measure";
        this.sampler = ::FrameQuality().jinit_FrameQuality_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_BaseAdaptiveQuality_2(source, tag) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseAdaptiveQuality();
        this.source = source;
        this.tag = tag;
        return this;
    }
    

    function restore_1(saved) {
        this.saved = saved;
        this.qualityLevel = (((saved >= ::FrameQuality.staticGet_LEGACY()) && (saved <= ::FrameQuality.staticGet_ULTRA())) ? saved : ::FrameQuality.staticGet_ULTRA());
    }
    

    function save_1(level) {
    }
    

    function qualityLevel_0() {
        return this.qualityLevel;
    }
    

    function legacy_0() {
        return (this.qualityLevel == ::FrameQuality.staticGet_LEGACY());
    }
    

    function start_1(maximum) {
        this.qualityLevel = ::Math.min_2(maximum, this.qualityLevel);
        this.sampler.reset_0();
        this.lastScene = ::FrameQuality.staticGet_NONE();
        this.reportedStable = false;
        ::LogUtil.getInstance_0().putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.tag).append_1(this.QUALITY).append_1(::FrameQuality.name_1(this.qualityLevel)).append_1(this.CACHED).appendboolean_1((this.saved == this.qualityLevel)), "toString_0"), this, this.START_METHOD);
    }
    

    function samplingDemo_0() {
        if ((this.source.scene_0() == ::FrameQuality.staticGet_DEMO())) {
            return true;
        }
        if ((this.lastScene != ::FrameQuality.staticGet_NONE())) {
            this.lastScene = ::FrameQuality.staticGet_NONE();
            this.sampler.reset_0();
            this.reportedStable = false;
        }
        return false;
    }
    

    function measure_3(now, drewScene, canRestartDemo) {
        if ((this.legacy_0() || this.pendingLegacy)) {
            return false;
        }
        local scene = (drewScene ? this.source.scene_0() : ::FrameQuality.staticGet_NONE());
        if ((scene != this.lastScene)) {
            this.lastScene = scene;
            this.reportedStable = false;
            this.sampler.reset_0();
        }
        if ((scene != ::FrameQuality.staticGet_DEMO())) {
            return false;
        }
        local target = this.source.targetMs_0();
        local result = this.sampler.sample_4(now, scene, target, this.qualityLevel);
        if ((result < 0)) {
            return false;
        }
        local stable = (result == this.qualityLevel);
        if ((stable && this.reportedStable)) {
            return false;
        }
        this.reportedStable = stable;
        this.pendingLegacy = ((result == ::FrameQuality.staticGet_LEGACY()) && !canRestartDemo);
        ::LogUtil.getInstance_0().putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.tag).append_1(this.MEASURED).append_1(::FrameQuality.name_1(this.qualityLevel)).append_1(this.SCENE).append_1(this.DEMO).append_1(this.AVERAGE_MS).appendint_1(this.sampler.averageMs_0()).append_1(this.TARGET_MS).appendint_1(target).append_1(this.LATE_PERCENT).appendint_1(this.sampler.latePercent_0()).append_1(this.QUALITY).append_1(::FrameQuality.name_1(result)).append_1(this.STABLE).appendboolean_1(stable).append_1(this.NEXT_LAUNCH).appendboolean_1(this.pendingLegacy), "toString_0"), this, this.MEASURE_METHOD);
        if ((result != this.saved)) {
            this.save_1(result);
            this.saved = result;
        }
        if ((stable || this.pendingLegacy)) {
            return false;
        }
        this.qualityLevel = result;
        return true;
    }
    

    function scaledSize_2(size, level) {
        if (((level == ::FrameQuality.staticGet_LOW()) || (level == ::FrameQuality.staticGet_MEDIUM()))) {
            return ::Math.max_2(1, (::jint(size * (((level == ::FrameQuality.staticGet_MEDIUM()) ? 3 : 2))) / 4));
        }
        return size;
    }
}


