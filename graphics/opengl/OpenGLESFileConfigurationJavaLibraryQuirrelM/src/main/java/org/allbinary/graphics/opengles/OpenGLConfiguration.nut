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

::OpenGLConfiguration <- class(::JObject) {
    static jclassname = "OpenGLConfiguration";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLConfiguration"];
    logUtil = null;
    FILE = null;
    commonStrings = null;
    tsUtil = null;
    opengl = false;
    type_ = null;
    imageColor = null;
    color = null;
    versionSelector = null;

    function initFields_OpenGLConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.FILE = "OpenGLConfiguration.dat";
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        this.opengl = false;
        this.type_ = ::OpenGLFeatureFactory.getInstance_0().OPENGL_AS_GAME_THREAD;
        this.imageColor = ::OpenGLFeatureFactory.getInstance_0().IMAGE_COLOR_DEPTH_4444;
        this.color = ::OpenGLFeatureFactory.getInstance_0().IMAGE_COLOR_DEPTH_4444;
        this.versionSelector = ::OpenGLFeatureFactory.getInstance_0().OPENGL_AUTO_SELECT;
    }
    function staticGet_instance() {
        if (::OpenGLConfiguration.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLConfiguration);
            if (!("OpenGLConfiguration.instance" in ::jstatic)) {
                ::jstatic["OpenGLConfiguration.instance"] <- null;
                ::jstatic["OpenGLConfiguration.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["OpenGLConfiguration.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLConfiguration.jclinitstate[0] != 3) ::jclinit(::OpenGLConfiguration);
        ::jstatic["OpenGLConfiguration.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLConfiguration, ["instance"]);
    }
    

    function getInstance_0() {
        if (::OpenGLConfiguration.jclinitstate[0] != 3) ::jclinit(::OpenGLConfiguration);
        if ((::OpenGLConfiguration.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::OpenGLConfiguration.staticSet_instance(::OpenGLConfiguration().jinit_OpenGLConfiguration_0());
        }
        return ::OpenGLConfiguration.staticGet_instance();
    }
    

    function jinit_OpenGLConfiguration_0() {
        if (::OpenGLConfiguration.jclinitstate[0] != 3) ::jclinit(::OpenGLConfiguration);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLConfiguration();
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
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function read_0() {
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        local fileInputStreamFactory = ::FileStreamFactory.getInstance_0();
        local fileInputStream = fileInputStreamFactory.getFileInputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, this.FILE);
        local dataInputStream = ::DataInputStream().jinit_DataInputStream_1(fileInputStream);
        local openGLValue = dataInputStream.readInt_0();
        if ((openGLValue == 0)) {
            this.setOpenGL_1(false);
        } else if ((openGLValue == 1)) {
            this.setOpenGL_1(true);
        } else {
            throw ::Exception().jinit_Exception_1("Invalid OpenGL Setting");
        }
        local version = dataInputStream.readUTF_0();
        if ((::jcall(this.tsUtil, "compareTo_2", version, ::jcall(openGLFeatureFactory.OPENGL_AUTO_SELECT, "getName_0")) == 0)) {
            this.setVersionSelector_1(openGLFeatureFactory.OPENGL_AUTO_SELECT);
        } else if ((::jcall(this.tsUtil, "compareTo_2", version, ::jcall(openGLFeatureFactory.OPENGL_MINIMUM, "getName_0")) == 0)) {
            this.setVersionSelector_1(openGLFeatureFactory.OPENGL_MINIMUM);
        } else {
            throw ::Exception().jinit_Exception_1(("OpenGLConfiguration: Error reading version selector: " + version));
        }
        local type_ = dataInputStream.readUTF_0();
        if ((::jcall(this.tsUtil, "compareTo_2", type_, ::jcall(openGLFeatureFactory.OPENGL_AS_GAME_THREAD, "getName_0")) == 0)) {
            this.setType_1(openGLFeatureFactory.OPENGL_AS_GAME_THREAD);
        } else if ((::jcall(this.tsUtil, "compareTo_2", type_, ::jcall(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS, "getName_0")) == 0)) {
            this.setType_1(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS);
        } else {
            throw ::Exception().jinit_Exception_1("OpenGLConfiguration: Error reading image color");
        }
        local imageColor = dataInputStream.readUTF_0();
        if ((::jcall(this.tsUtil, "compareTo_2", imageColor, ::jcall(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444, "getName_0")) == 0)) {
            this.setImageColor_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if ((::jcall(this.tsUtil, "compareTo_2", imageColor, ::jcall(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444, "getName_0")) == 0)) {
            this.setImageColor_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if ((::jcall(this.tsUtil, "compareTo_2", imageColor, ::jcall(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444, "getName_0")) == 0)) {
            this.setImageColor_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else {
            throw ::Exception().jinit_Exception_1(("OpenGLConfiguration: Error reading image color: " + imageColor));
        }
        local color = dataInputStream.readUTF_0();
        if ((::jcall(this.tsUtil, "compareTo_2", color, ::jcall(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444, "getName_0")) == 0)) {
            this.setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
        } else if ((::jcall(this.tsUtil, "compareTo_2", color, ::jcall(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565, "getName_0")) == 0)) {
            this.setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
        } else if ((::jcall(this.tsUtil, "compareTo_2", color, ::jcall(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888, "getName_0")) == 0)) {
            this.setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
        } else {
            throw ::Exception().jinit_Exception_1(("OpenGLConfiguration: Error reading color: " + color));
        }
        ::PreLogUtil.put_3(("Read Configuration: " + this.toString_0()), this, "read");
    }
    

    function write_0() {
        local closeable = ::NullCloseable.staticGet_NULL_CLOSEABLE();
        local jthrown1 = null;
        try {
            try {
            ::PreLogUtil.put_3(("Write Configuration: " + this.toString_0()), this, "write");
            local fileInputStreamFactory = ::FileStreamFactory.getInstance_0();
            local fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, this.FILE);
            local dataOutputStream = ::AbDataOutputStream().jinit_AbDataOutputStream_1(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isOpenGL_0()) {
                dataOutputStream.writeInt_1(1);
            } else {
                dataOutputStream.writeInt_1(0);
            }
            dataOutputStream.writeUTF_1(::jcall(this.getVersionSelector_0(), "getName_0"));
            dataOutputStream.writeUTF_1(::jcall(this.getType_0(), "getName_0"));
            dataOutputStream.writeUTF_1(::jcall(this.getImageColor_0(), "getName_0"));
            dataOutputStream.writeUTF_1(::jcall(this.getColor_0(), "getName_0"));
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
    

    function init_0() {
        local features = ::Features.getInstance_0();
        if (::ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(::MainFeatureFactory.getInstance_0().STATIC)) {
            local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
            if (this.isOpenGL_0()) {
                if (((features.isFeature_1(openGLFeatureFactory.OPENGL_2D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D)) || features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D))) {
                    if (!features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
                        this.logUtil.putF_3("Turning on OpenGL as Default", this, this.commonStrings.INIT);
                        features.addDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL);
                        this.logUtil.putF_3(("Using OpenGL Type Feature: " + ::jstr(this.getType_0())), this, this.commonStrings.INIT);
                        features.addDefault_1(this.getType_0());
                        this.logUtil.putF_3(("Using OpenGL ImageColor Feature: " + ::jstr(this.getImageColor_0())), this, this.commonStrings.INIT);
                        features.addDefault_1(this.getImageColor_0());
                        this.logUtil.putF_3(("Using OpenGL Color Feature: " + ::jstr(this.getColor_0())), this, this.commonStrings.INIT);
                        features.addDefault_1(this.getColor_0());
                        this.logUtil.putF_3(("Using OpenGL Version Selector Feature: " + ::jstr(this.getVersionSelector_0())), this, this.commonStrings.INIT);
                        features.addDefault_1(this.getVersionSelector_0());
                    }
                } else {
                    this.logUtil.putF_3("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, this.commonStrings.INIT);
                }
            } else {
                this.logUtil.putF_3("OpenGL is Off", this, this.commonStrings.INIT);
            }
        } else {
            if ((this.isOpenGL_0() && !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
                ::PreLogUtil.put_3("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, this.commonStrings.INIT);
            }
        }
        ::PreLogUtil.put_3(this.toString_0(), this, this.commonStrings.INIT);
    }
    

    function update_2(gameFeature, colorLocked) {
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        local modified = false;
        if ((gameFeature == openGLFeatureFactory.OPENGL)) {
            if (features.isFeature_1(gameFeature)) {
                if (!this.isOpenGL_0()) {
                    this.setOpenGL_1(true);
                    modified = true;
                }
            } else {
                if (this.isOpenGL_0()) {
                    this.setOpenGL_1(false);
                    modified = true;
                }
            }
        }
        if (((gameFeature == openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) || (gameFeature == openGLFeatureFactory.OPENGL_AS_GAME_THREAD))) {
            if (features.isFeature_1(gameFeature)) {
                if ((gameFeature != this.getType_0())) {
                    this.setType_1(gameFeature);
                    modified = true;
                }
            }
        }
        if ((((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) || (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)) || (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888))) {
            if (features.isFeature_1(gameFeature)) {
                if ((this.getImageColor_0() != gameFeature)) {
                    this.setImageColor_1(gameFeature);
                    if (colorLocked) {
                        if ((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) {
                            this.setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
                        } else if ((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)) {
                            this.setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
                        } else if ((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)) {
                            this.setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
                        }
                    }
                    modified = true;
                }
            }
        }
        if ((((gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) || (gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) || (gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888))) {
            if (features.isFeature_1(gameFeature)) {
                if ((this.getColor_0() != gameFeature)) {
                    this.setColor_1(gameFeature);
                    modified = true;
                }
            }
        }
        if (((gameFeature == openGLFeatureFactory.OPENGL_AUTO_SELECT) || (gameFeature == openGLFeatureFactory.OPENGL_MINIMUM))) {
            if (features.isFeature_1(gameFeature)) {
                this.setVersionSelector_1(gameFeature);
            }
            modified = true;
        }
        if (modified) {
            this.write_0();
        }
    }
    

    function setOpenGL_1(opengl) {
        this.opengl = opengl;
    }
    

    function isOpenGL_0() {
        return this.opengl;
    }
    

    function setImageColor_1(imageColor) {
        this.imageColor = imageColor;
    }
    

    function getImageColor_0() {
        return this.imageColor;
    }
    

    function setColor_1(color) {
        this.color = color;
    }
    

    function getColor_0() {
        return this.color;
    }
    

    function setVersionSelector_1(versionSelector) {
        this.versionSelector = versionSelector;
    }
    

    function getVersionSelector_0() {
        return this.versionSelector;
    }
    

    function setType_1(type_) {
        this.type_ = type_;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local stringUtil = ::StringUtil.getInstance_0();
        stringBuffer.append_1(" isOpenGL: ");
        stringBuffer.appendboolean_1(this.isOpenGL_0());
        stringBuffer.append_1(" VersionSelector: ");
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.getVersionSelector_0()));
        stringBuffer.append_1(" Type: ");
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.getType_0()));
        stringBuffer.append_1(" Image Color: ");
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.getImageColor_0()));
        stringBuffer.append_1(" Color: ");
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.getColor_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
}


