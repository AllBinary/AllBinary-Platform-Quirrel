// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::OpenGLLogUtil <- class(::JObject) {
    static jclassname = "OpenGLLogUtil";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLLogUtil"];
    MAX_TEXTURE = null;
    LOG_ERROR = null;
    IMAGE = null;

    function initFields_OpenGLLogUtil() {
        this.MAX_TEXTURE = " Max Texture Size: ";
        this.LOG_ERROR = "logError";
        this.IMAGE = " Image: ";
    }

    function jinit_OpenGLLogUtil_0() {
        if (::OpenGLLogUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLLogUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLLogUtil();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLLogUtil.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLLogUtil);
            if (!("OpenGLLogUtil.instance" in ::jstatic)) {
                ::jstatic["OpenGLLogUtil.instance"] <- null;
                ::jstatic["OpenGLLogUtil.instance"] <- ::OpenGLLogUtil().jinit_OpenGLLogUtil_0();
            }
        }
        return ::jstatic["OpenGLLogUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLLogUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLLogUtil);
        ::jstatic["OpenGLLogUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLLogUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLLogUtil.staticGet_instance();
    }
    

    function logError_1(gl) {
        local error_ = gl.glGetError_0();
        if ((error_ != ::GL10.staticGet_GL_NO_ERROR())) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::OpenGLStrings.getInstance_0().GL_ERROR_LABEL);
            stringBuffer.appendint_1(error_);
            if ((error_ == 1281)) {
                stringBuffer.append_1(this.MAX_TEXTURE);
                local maxTextureSize = ::jnewarray(1, 0);
                gl.glGetIntegerv_3(::GL10.staticGet_GL_MAX_TEXTURE_SIZE(), maxTextureSize, 0);
                stringBuffer.appendint_1(maxTextureSize[0]);
            }
            if ((error_ == 1280)) {
                ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, ::OpenGLStrings.getInstance_0().SET);
            } else {
                ::ForcedLogUtil.log_2(::jcall(stringBuffer, "toString_0"), this);
            }
        }
    }
    

    function logError_2(gl, image) {
        local error_ = gl.glGetError_0();
        if ((error_ != ::GL10.staticGet_GL_NO_ERROR())) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::OpenGLStrings.getInstance_0().GL_ERROR_LABEL);
            stringBuffer.appendint_1(error_);
            if ((error_ == 1281)) {
                stringBuffer.append_1(this.MAX_TEXTURE);
                local maxTextureSize = ::jnewarray(1, 0);
                gl.glGetIntegerv_3(::GL10.staticGet_GL_MAX_TEXTURE_SIZE(), maxTextureSize, 0);
                stringBuffer.appendint_1(maxTextureSize[0]);
            }
            stringBuffer.append_1(this.IMAGE);
            stringBuffer.append_1(::jcall(image, "toString_0"));
            ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, this.LOG_ERROR);
        }
    }
}


