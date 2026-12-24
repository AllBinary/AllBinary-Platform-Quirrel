// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::OpenGLUtil <- class(::JObject) {
    static jclassname = "OpenGLUtil";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLUtil"];
    logUtil = null;
    commonStrings = null;
    renderStrings = null;
    canvasStrings = null;
    displayInfoSingleton = null;
    preResourceImageUtil = null;
    lockObject = null;
    anyType = null;
    list = null;
    runnableList = null;
    created = false;
    surfaceCreatedAndInitialized = false;

    function initFields_OpenGLUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.renderStrings = ::RendererStrings.getInstance_0();
        this.canvasStrings = ::CanvasStrings.getInstance_0();
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
        this.lockObject = ::SynchObject().jinit_SynchObject_0();
        this.anyType = ::SynchObject().jinit_SynchObject_0();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.runnableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.created = false;
        this.surfaceCreatedAndInitialized = false;
    }

    function jinit_OpenGLUtil_0() {
        if (::OpenGLUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLUtil();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLUtil.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLUtil);
            if (!("OpenGLUtil.instance" in ::jstatic)) {
                ::jstatic["OpenGLUtil.instance"] <- null;
                ::jstatic["OpenGLUtil.instance"] <- ::OpenGLUtil().jinit_OpenGLUtil_0();
            }
        }
        return ::jstatic["OpenGLUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLUtil);
        ::jstatic["OpenGLUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLUtil.staticGet_instance();
    }
    

    function onSurfaceCreated_1(gl) {
        try {
            if (!this.created) {
                this.created = true;
                ::PreLogUtil.put_3((::CommonLabels.getInstance_0().START_LABEL + ::jcall(::OpenGLCapabilities.getInstance_0(), "toString_0")), this, this.renderStrings.ON_SURFACE_CREATED);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function onSurfaceCreated_2(gl, loadTextures) {
        try {
            loadTextures.load_1(gl);
            ::OpenGLLogUtil.getInstance_0().logError_1(gl);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function onSurfaceChanged_2(gl, graphics) {
        if (!this.surfaceCreatedAndInitialized) {
            graphics.init_0();
            this.surfaceCreatedAndInitialized = true;
        }
        graphics.update_0();
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.update_1(graphics);
        (::OpenGLImageCacheFactory.getInstance_0()).update_1(gl);
        this.processRunnables_0();
        this.set_1(gl);
    }
    

    function addImage_1(image) {
        local encapsulateImage = this.preResourceImageUtil.encapsulate_1(image);
        if ((encapsulateImage != image)) {
            {
                this.list.add_1(encapsulateImage);
            }
            return encapsulateImage;
        }
        return image;
    }
    

    function clear_0() {
        {
            this.list.clear_0();
        }
    }
    

    function addRunnable_1(runnable) {
        {
            if (!::jcall(this.runnableList, "contains_1", runnable)) {
                this.runnableList.add_1(runnable);
                this.displayInfoSingleton.add_1(this.canvasStrings.SCALED_IMAGES);
            }
        }
    }
    

    function processRunnables_0() {
        {
            local runnable = null;
            local size = this.runnableList.size_0();
            for (local index = 0; (index < size); index++) {
                runnable = this.runnableList.get_1(index);
                runnable.run_0();
            }
            this.runnableList.clear_0();
        }
    }
    

    function set_1(gl) {
        local size = this.list.size_0();
        local image = null;
        for (local index2 = 0; (index2 < size); index2++) {
            image = this.list.get_1(index2);
            image.set_1(gl);
        }
    }
}


