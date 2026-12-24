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
// package org.allbinary.graphics.opengles

::OpenGLCapabilities <- class(::JObject) {
    static jclassname = "OpenGLCapabilities";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLCapabilities"];
    logUtil = null;
    CUSTOM_GL_SURFACE_VIEW = false;
    stringUtil = null;
    initialized = false;
    glVersionString = null;
    glShaderVersionString = null;
    shaderVersion = 0;
    glRenderer = null;
    glVendor = null;
    glExtensions = null;
    possiblyAccelerated = false;
    acceleratedString = null;
    maxTextureSize = 0;
    VERSION_1_0 = null;
    VERSION_1_1 = null;
    VERSION_2_0 = null;
    VERSION_3_0 = null;
    VERSION_3_1 = null;
    VERSION_3_2 = null;
    VERSION_HIGHER_THAN_EXISTS = null;
    VERSION_UNK = null;
    GL_EXT_GPU_SHADER_100 = null;
    GL_EXT_GPU_SHADER4 = null;
    glVersion = null;
    glInstanceVersion = null;
    glExtensionDrawTexture = false;
    glThreedDrawTexture = false;
    glExtensionGPUShader4 = false;
    glExtensionGPUShader100 = false;
    vertexBufferObjectSupport = false;

    function initFields_OpenGLCapabilities() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.CUSTOM_GL_SURFACE_VIEW = true;
        this.stringUtil = ::StringUtil.getInstance_0();
        this.initialized = false;
        this.glVersionString = this.stringUtil.EMPTY_STRING;
        this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
        this.shaderVersion = 0;
        this.glRenderer = this.stringUtil.EMPTY_STRING;
        this.glVendor = this.stringUtil.EMPTY_STRING;
        this.glExtensions = this.stringUtil.EMPTY_STRING;
        ;
        this.acceleratedString = this.stringUtil.EMPTY_STRING;
        this.maxTextureSize = 64;
        this.VERSION_1_0 = "1.0";
        this.VERSION_1_1 = "1.1";
        this.VERSION_2_0 = "2.0";
        this.VERSION_3_0 = "3.0";
        this.VERSION_3_1 = "3.1";
        this.VERSION_3_2 = "3.2";
        this.VERSION_HIGHER_THAN_EXISTS = "999.999";
        this.VERSION_UNK = "Unk";
        this.GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100";
        this.GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4";
        this.glVersion = this.glVersionString;
        this.glInstanceVersion = this.VERSION_UNK;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::OpenGLCapabilities.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLCapabilities);
            if (!("OpenGLCapabilities.instance" in ::jstatic)) {
                ::jstatic["OpenGLCapabilities.instance"] <- null;
                ::jstatic["OpenGLCapabilities.instance"] <- ::OpenGLCapabilities().jinit_OpenGLCapabilities_0();
            }
        }
        return ::jstatic["OpenGLCapabilities.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLCapabilities.jclinitstate[0] != 3) ::jclinit(::OpenGLCapabilities);
        ::jstatic["OpenGLCapabilities.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLCapabilities, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLCapabilities.staticGet_instance();
    }
    

    function jinit_OpenGLCapabilities_0() {
        if (::OpenGLCapabilities.jclinitstate[0] != 3) ::jclinit(::OpenGLCapabilities);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLCapabilities();
        return this;
    }
    

    function isInitialized_0() {
        return this.initialized;
    }
    

    function requireInitialization_0() {
    }
    

    function initCapabilities_1(gl) {
        local METHOD_NAME = "initGLCapabilities";
        try {
            local features = ::Features.getInstance_0();
            local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
            local openGLImageSpecificFactory = ::OpenGLImageSpecificFactory.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            this.glVersionString = gl.glGetString_1(::GL10.staticGet_GL_VERSION());
            local GL_SHADING_LANGUAGE_VERSION = 0x8b8c;
            local fixedES = ((this.glVersionString != null) && (((::jcall(this.glVersionString, "startsWith_1", "OpenGL ES-CM 1.") || ::jcall(this.glVersionString, "startsWith_1", "OpenGL ES-CL 1.")) || ::jcall(this.glVersionString, "startsWith_1", "OpenGL ES 1."))));
            this.glShaderVersionString = (fixedES ? null : gl.glGetString_1(GL_SHADING_LANGUAGE_VERSION));
            if ((this.glShaderVersionString == null)) {
                this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
            }
            try {
                if (((this.glShaderVersionString != null) && (::jcall(this.glShaderVersionString, "indexOf_1", '.') >= 0))) {
                    local startIndex = ::jcall(this.glShaderVersionString, "lastIndexOf_1", ' ');
                    if ((startIndex >= 0)) {
                        this.glShaderVersionString = ::jcall(this.glShaderVersionString, "substring_1", ::jint(startIndex + 1));
                    }
                    this.shaderVersion = ::Integer.parseInt_1(::jcall(this.glShaderVersionString, "replace_2", ::CommonSeps.getInstance_0().PERIOD, ::StringUtil.getInstance_0().EMPTY_STRING));
                }
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, METHOD_NAME, e);
                } else {
                    throw jcaught1;
                }
            }
            this.glRenderer = gl.glGetString_1(::GL10.staticGet_GL_RENDERER());
            this.glVendor = gl.glGetString_1(::GL10.staticGet_GL_VENDOR());
            this.glExtensions = gl.glGetString_1(::GL10.staticGet_GL_EXTENSIONS());
            if ((::jcall(this.glExtensions, "indexOf_1", this.GL_EXT_GPU_SHADER_100) >= 0)) {
                this.glExtensionGPUShader100 = true;
            } else {
                this.glExtensionGPUShader100 = false;
            }
            if ((::jcall(this.glExtensions, "indexOf_1", this.GL_EXT_GPU_SHADER4) >= 0)) {
                this.glExtensionGPUShader4 = true;
            } else {
                this.glExtensionGPUShader4 = false;
            }
            if ((this.glRenderer == null)) {
                this.glRenderer = this.stringUtil.EMPTY_STRING;
            }
            if ((::jcall(::jcall(this.glRenderer, "toLowerCase_0"), "indexOf_1", "pixelflinger") >= 0)) {
                this.acceleratedString = ("Probably Not for " + this.glRenderer);
                this.possiblyAccelerated = false;
            } else {
                this.acceleratedString = ("Probably for " + this.glRenderer);
                this.possiblyAccelerated = true;
            }
            this.glExtensionDrawTexture = false;
            if ((this.glVersionString == null)) {
                this.glVersionString = this.stringUtil.EMPTY_STRING;
                this.glVersion = this.VERSION_UNK;
            } else if ((::jcall(this.glVersionString, "indexOf_1", " 1.0") >= 0)) {
                this.glVersion = this.VERSION_1_0;
            } else if ((::jcall(this.glVersionString, "indexOf_1", " 1.1") >= 0)) {
                this.glVersion = this.VERSION_1_1;
            } else if (::jcall(this.glVersionString, "startsWith_1", "OpenGL ES 2.0")) {
                this.glVersion = this.VERSION_2_0;
            } else if (::jcall(this.glVersionString, "startsWith_1", "OpenGL ES 3.0")) {
                this.glVersion = this.VERSION_3_0;
            } else if (::jcall(this.glVersionString, "startsWith_1", "OpenGL ES 3.1")) {
                this.glVersion = this.VERSION_3_1;
            } else if (::jcall(this.glVersionString, "startsWith_1", "OpenGL ES 3.2")) {
                this.glVersion = this.VERSION_3_2;
            } else {
                this.glVersion = this.VERSION_UNK;
            }
            if (::jinstanceof(gl, "GL11")) {
                this.glInstanceVersion = this.VERSION_1_1;
            } else if (::jinstanceof(gl, "GL10")) {
                this.glInstanceVersion = this.VERSION_1_0;
            }
            if ((this.glVendor == null)) {
                this.glVendor = this.stringUtil.EMPTY_STRING;
            }
            if ((this.glExtensions == null)) {
                this.glExtensions = this.stringUtil.EMPTY_STRING;
            }
            if (this.possiblyAccelerated) {
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("VBO:?").appendboolean_1(((this.glInstanceVersion == this.VERSION_1_1))).append_1("||").appendboolean_1(this.isExtension_1(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)), "toString_0"), this, METHOD_NAME);
                if ((((this.glInstanceVersion == this.VERSION_1_1) || this.isExtension_1(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)))) {
                    if (::AndroidUtil.isAndroid_0()) {
                        ::PreLogUtil.put_3("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME);
                    } else {
                        ::PreLogUtil.put_3("VBO implementation was detected, but disabled for now", this, METHOD_NAME);
                    }
                }
            }
            local stringUtil = ::StringUtil.getInstance_0();
            if (features.isDefault_1(openGLFeatureFactory.OPENGL_AUTO_SELECT)) {
                if (this.vertexBufferObjectSupport) {
                    openGLImageSpecificFactory.setImageFactory_1(::OpenGLESGL11VBOImageFactory().jinit_OpenGLESGL11VBOImageFactory_0());
                } else {
                    stringBuffer.append_1("OpenGL is on but ");
                    stringBuffer.append_1(::jcall(stringUtil, "toString_1", openGLFeatureFactory.OPENGL_DRAW_TEXTURE));
                    stringBuffer.append_1(" was not available");
                    ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
                    openGLImageSpecificFactory.setImageFactory_1(::OpenGLESGL10ImageFactory().jinit_OpenGLESGL10ImageFactory_0());
                }
            } else {
                stringBuffer.append_1(::jcall(stringUtil, "toString_1", openGLFeatureFactory.OPENGL_AUTO_SELECT));
                stringBuffer.append_1(" is not on");
                ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
                openGLImageSpecificFactory.setImageFactory_1(::OpenGLESGL10ImageFactory().jinit_OpenGLESGL10ImageFactory_0());
            }
            local maxTextureSizeArray = ::jnewarray(1, 0);
            gl.glGetIntegerv_3(::GL10.staticGet_GL_MAX_TEXTURE_SIZE(), maxTextureSizeArray, 0);
            this.maxTextureSize = maxTextureSizeArray[0];
            this.initialized = true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, METHOD_NAME, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function isExtension_1(gameFeature) {
        local index = ::jcall(this.glExtensions, "indexOf_1", ::jcall(gameFeature, "getName_0"));
        if ((index >= 0)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isGlExtensionDrawTexture_0() {
        this.requireInitialization_0();
        return this.glExtensionDrawTexture;
    }
    

    function isGlExtensionGPUShader100_0() {
        return this.glExtensionGPUShader100;
    }
    

    function isGlExtensionGPUShader4_0() {
        this.requireInitialization_0();
        return this.glExtensionGPUShader4;
    }
    

    function getGlVersion_0() {
        this.requireInitialization_0();
        return this.glVersion;
    }
    

    function getGlVersionString_0() {
        this.requireInitialization_0();
        return this.glVersionString;
    }
    

    function getGlShaderVersion_0() {
        this.requireInitialization_0();
        return this.glShaderVersionString;
    }
    

    function isGlThreedDrawTexture_0() {
        this.requireInitialization_0();
        return this.glThreedDrawTexture;
    }
    

    function getGlRenderer_0() {
        this.requireInitialization_0();
        return this.glRenderer;
    }
    

    function isVertexBufferObjectSupport_0() {
        this.requireInitialization_0();
        return this.vertexBufferObjectSupport;
    }
    

    function isTextureSizeValid_1(widthAndHeight) {
        this.requireInitialization_0();
        if ((this.maxTextureSize >= widthAndHeight)) {
            return true;
        }
        return false;
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("GL_VERSION: ");
        stringBuffer.append_1(this.glVersionString);
        stringBuffer.append_1(" GL_SHADING_LANGUAGE_VERSION: ");
        stringBuffer.append_1(this.glShaderVersionString);
        stringBuffer.append_1(" GL_RENDERER: ");
        stringBuffer.append_1(this.glRenderer);
        stringBuffer.append_1(" GL_VENDOR: ");
        stringBuffer.append_1(this.glVendor);
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(" Is Accelerated: ");
        stringBuffer.append_1(this.acceleratedString);
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(" VBO Support: ");
        stringBuffer.appendboolean_1(this.isVertexBufferObjectSupport_0());
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(" Max Texture Size: ");
        stringBuffer.appendint_1(this.maxTextureSize);
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(" GL_EXTENSIONS: ");
        try {
            local tokenizer = ::Tokenizer().jinit_Tokenizer_1(commonSeps.SPACE);
            local list = tokenizer.getTokensFromString_2(this.glExtensions, ::BasicArrayListD().jinit_BasicArrayListD_0());
            local size = list.size_0();
            for (local index = 0; (index < size); index++) {
                stringBuffer.append_1(commonSeps.NEW_LINE);
                stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", list.objectArray[index]));
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
            } else {
                throw jcaught2;
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


