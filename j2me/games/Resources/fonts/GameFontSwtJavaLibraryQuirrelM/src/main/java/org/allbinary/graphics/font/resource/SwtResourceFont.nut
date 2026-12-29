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
// package org.allbinary.graphics.font.resource

// Draws the text of an SWT program without OpenGL with a font file from the resources of the program. 
::SwtResourceFont <- class(::JObject) {
    static jclassname = "SwtResourceFont";
    static jpackage = "org.allbinary.graphics.font.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "SwtResourceFont"];
    logUtil = null;
    INSTALL = null;

    function initFields_SwtResourceFont() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.INSTALL = "install";
    }
    function staticGet_instance() {
        if (::SwtResourceFont.jclinitstate[0] != 3) {
            ::jclinit(::SwtResourceFont);
            if (!("SwtResourceFont.instance" in ::jstatic)) {
                ::jstatic["SwtResourceFont.instance"] <- null;
                ::jstatic["SwtResourceFont.instance"] <- ::SwtResourceFont().jinit_SwtResourceFont_0();
            }
        }
        return ::jstatic["SwtResourceFont.instance"];
    }
    function staticSet_instance(value) {
        if (::SwtResourceFont.jclinitstate[0] != 3) ::jclinit(::SwtResourceFont);
        ::jstatic["SwtResourceFont.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SwtResourceFont, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SwtResourceFont.staticGet_instance();
    }
    

    function jinit_SwtResourceFont_0() {
        if (::SwtResourceFont.jclinitstate[0] != 3) ::jclinit(::SwtResourceFont);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SwtResourceFont();
        return this;
    }
    

    function install_2(name, resource) {
        try {
            local path = this.getFile_1(resource).getPath_0();
            local loaded = [false];
            ::SwtDeviceComponent.syncExec_1(::SwtResourceFont_SwtResourceFont_Anon_install_1().jinit_SwtResourceFont_SwtResourceFont_Anon_install_1_2(loaded, path));
            if (!loaded[0]) {
                throw ::Exception().jinit_Exception_1(path);
            }
            ::SwtFontManager.setFaceName_1(name);
            (::DeviceFactory.getDevice_0().getFontManager_0()).init_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(::CommonStrings.getInstance_0().EXCEPTION, this, this.INSTALL, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getFile_1(resource) {
        local outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
        local inputStream = ::jcall(::ResourceUtil.getInstance_0(), "getResourceAsStream_1", resource);
        local jthrown1 = null;
        try {
            try {
            local buffer = ::jnewarray(8192, 0);
            local size = inputStream.read_1(buffer);
            while ((size > 0)) {
                outputStream.write_3(buffer, 0, size);
                size = inputStream.read_1(buffer);
            }
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            inputStream.close_0();
        if (jthrown1 != null) throw jthrown1;
        local fontAsBytes = outputStream.toByteArray_0();
        local file = ::File().jinit_File_2(::System.getProperty_1("java.io.tmpdir"), (("allbinary_" + ::jcall(resource, "substring_1", 1)) + ".ttf"));
        if ((::jcall(file, "length_0") != fontAsBytes.len())) {
            local fileOutputStream = ::FileOutputStream().jinit_FileOutputStream_1(file);
            local jthrown2 = null;
            try {
                try {
                fileOutputStream.write_1(fontAsBytes);
            } catch (jcaught2) {
                throw jcaught2;
            }
            } catch (jfinally2) {
                jthrown2 = jfinally2;
            }
                fileOutputStream.close_0();
            if (jthrown2 != null) throw jthrown2;
        }
        return file;
    }
}

::SwtResourceFont_SwtResourceFont_Anon_install_1 <- class(::JObject) {
    static jclassname = "SwtResourceFont_SwtResourceFont_Anon_install_1";
    static jpackage = "org.allbinary.graphics.font.resource";
    static jinterfaces = " Runnable ";
    loaded = null;
    path = null;

    function initFields_SwtResourceFont_SwtResourceFont_Anon_install_1() {
            ;
            ;
    }
        

        function jinit_SwtResourceFont_SwtResourceFont_Anon_install_1_2(loaded, path) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SwtResourceFont_SwtResourceFont_Anon_install_1();
            this.loaded = loaded;
            this.path = path;
            return this;
        }
        

        function run_0() {
            this.loaded[0] = ::EclipseDisplay.getCurrent_0().loadFont_1(this.path);
        }
}


