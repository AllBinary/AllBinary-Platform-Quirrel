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
// package org.allbinary.logic.system.loader

::AbeClassLoader <- class(::ClassLoader) {
    static jclassname = "AbeClassLoader";
    static jpackage = "org.allbinary.logic.system.loader";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbeClassLoader"];
    logUtil = null;
    abCryptUtil = null;
    LOAD_CLASS = null;
    ENCRYPTED_EXTENSION = null;
    key = null;

    function initFields_AbeClassLoader() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abCryptUtil = ::AbCryptUtil.getInstance_0();
        this.LOAD_CLASS = "loadClass";
        this.ENCRYPTED_EXTENSION = (::AbPathData.getInstance_0().EXTENSION_SEP + "abc");
        ;
    }
    function staticGet_classes() {
        if (::AbeClassLoader.jclinitstate[0] != 3) {
            ::jclinit(::AbeClassLoader);
            if (!("AbeClassLoader.classes" in ::jstatic)) {
                ::jstatic["AbeClassLoader.classes"] <- null;
                ::jstatic["AbeClassLoader.classes"] <- ::StdUtil.getInstance_0().createHashMap_0();
            }
        }
        return ::jstatic["AbeClassLoader.classes"];
    }
    function staticSet_classes(value) {
        if (::AbeClassLoader.jclinitstate[0] != 3) ::jclinit(::AbeClassLoader);
        ::jstatic["AbeClassLoader.classes"] <- value;
        return value;
    };
    function staticGet_PATH() {
        if (::AbeClassLoader.jclinitstate[0] != 3) {
            ::jclinit(::AbeClassLoader);
            if (!("AbeClassLoader.PATH" in ::jstatic)) {
                ::jstatic["AbeClassLoader.PATH"] <- null;
                ::jstatic["AbeClassLoader.PATH"] <- null;
            }
        }
        return ::jstatic["AbeClassLoader.PATH"];
    }
    function staticSet_PATH(value) {
        if (::AbeClassLoader.jclinitstate[0] != 3) ::jclinit(::AbeClassLoader);
        ::jstatic["AbeClassLoader.PATH"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbeClassLoader, ["classes", "PATH"]);
    }
    

    function jinit_AbeClassLoader_2(parent, key) {
        if (::AbeClassLoader.jclinitstate[0] != 3) ::jclinit(::AbeClassLoader);
        ::ClassLoader.jinit_ClassLoader_1.call(this, parent);
        this.initFields_AbeClassLoader();
        this.key = key;
        ::AbeClassLoader.staticSet_PATH((::URLGLOBALS.getWebappPath_0() + "WEB-INF/classes/"));
        return this;
    }
    

    function findLoadedClass1_1(name) {
        return ::AbeClassLoader.staticGet_classes().get_1(name);
    }
    

    function loadClass_1(name) {
        return this.loadClass_2(name, false);
    }
    

    function loadClass_2(name, resolve) {
        local loadedWith = "findLoadedClass1";
        local logBuffer = ::LogBuffer().jinit_LogBuffer_0();
        try {
            local myClass = this.findLoadedClass1_1(name);
            if ((myClass == null)) {
                try {
                    loadedWith = "super.loadClass";
                    local normalClass = ::ClassLoader.loadClass_2.call(this, name, resolve);
                    if ((normalClass != null)) {
                        return normalClass;
                    }
                } catch (jcaught1v) {
                    local jcaught1 = ::jcatch(jcaught1v);
                    if (::jinstanceof(jcaught1, "ClassNotFoundException")) {
                        local e = jcaught1;
                    logBuffer.add_1(::LogFactory.getInstance_4(((("Failed to Load Class: " + name) + "\nwith: ") + loadedWith), this, this.LOAD_CLASS, e));
                    } else if (::jinstanceof(jcaught1, "Exception")) {
                        local e = jcaught1;
                    logBuffer.add_1(::LogFactory.getInstance_4(((("Failed to Load Class: " + name) + "\nwith: ") + loadedWith), this, this.LOAD_CLASS, e));
                    } else if (::jinstanceof(jcaught1, "NoClassDefFoundError")) {
                        local e = jcaught1;
                    logBuffer.add_1(::LogFactory.getInstanceF_3(((("NoClassDefFoundError Failed Loaded Class: " + name) + "\nwith: ") + loadedWith), this, this.LOAD_CLASS));
                    } else {
                        throw jcaught1;
                    }
                }
                local classBytes = this.loadClassBytesFromFile_1(name);
                if ((classBytes == null)) {
                    throw ::ClassNotFoundException().jinit_ClassNotFoundException_1(((("My Bytes not loaded for: " + name) + "\nwith: ") + "loadClassBytes"));
                }
                myClass = this.defineClass_4(name, classBytes, 0, classBytes.len());
                if ((myClass == null)) {
                    throw ::ClassNotFoundException().jinit_ClassNotFoundException_1(((("My Class Not Defineable for: " + name) + "\nwith: ") + "loadClassBytes"));
                }
                ::AbeClassLoader.staticGet_classes().put_2(name, myClass);
            } else {
                logBuffer.add_1(::LogFactory.getInstanceF_3(((("Already Loaded: " + name) + "\nwith: ") + loadedWith), this, this.LOAD_CLASS));
            }
            this.resolveClass_1(myClass);
            return myClass;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                logBuffer.logAll_0();
                this.logUtil.put_4(((("Failure loading: " + name) + "\nwith: ") + loadedWith), this, this.LOAD_CLASS, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function loadClassBytesFromFile_1(name) {
        local in_ = null;
        local cname = ::StringUtil.getInstance_0().EMPTY_STRING;
        try {
            cname = ((::AbeClassLoader.staticGet_PATH() + ::jcall(name, "replace_2", '.', ::AbPathData.getInstance_0().SEPARATORCHAR)) + this.ENCRYPTED_EXTENSION);
            in_ = ::FileInputStream().jinit_FileInputStream_1(cname);
            local decrypted = this.abCryptUtil.decrypt_2(in_, this.key);
            return decrypted;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "IOException")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.put_4(((("(Before LogBuffer Output) Failure loading Encrypted: " + name) + " File: ") + cname), "AbeClassLoader", "loadClassBytes", e);
            }
            ::StreamUtil.getInstance_0().close_1(in_);
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local loadedWith = "loadClassBytes";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.put_4(((((("(Before LogBuffer Output) Failed to Loaded Class: " + name) + " File: ") + cname) + "\nwith: ") + loadedWith), this, "loadClassBytes", e);
            }
            } else if (::jinstanceof(jcaught2, "NoClassDefFoundError")) {
                local e = jcaught2;
            local loadedWith = "loadClassBytes";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.putF_3(((((("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " + name) + " File: ") + cname) + "\nwith: ") + loadedWith), this, "loadClassBytes");
            }
            } else {
                throw jcaught2;
            }
        }
        return null;
    }
    

    function oldLoadClass_2(name, resolve) {
        local loadedWith = "findLoadedClass1";
        try {
            local myClass = this.findLoadedClass1_1(name);
            if ((myClass == null)) {
                try {
                    loadedWith = "super.loadClass";
                    local normalClass = ::ClassLoader.loadClass_2.call(this, name, resolve);
                    if ((normalClass != null)) {
                        return normalClass;
                    }
                } catch (jcaught4v) {
                    local jcaught4 = ::jcatch(jcaught4v);
                    if (::jinstanceof(jcaught4, "ClassNotFoundException")) {
                        local e = jcaught4;
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADER)) {
                        this.logUtil.putF_3(((("Failed Loaded Class: " + name) + " with: ") + loadedWith), this, this.LOAD_CLASS);
                    }
                    } else if (::jinstanceof(jcaught4, "Exception")) {
                        local e = jcaught4;
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADER)) {
                        this.logUtil.putF_3(((("Failed Loaded Class: " + name) + " with: ") + loadedWith), this, this.LOAD_CLASS);
                    }
                    } else if (::jinstanceof(jcaught4, "NoClassDefFoundError")) {
                        local e = jcaught4;
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADER)) {
                        this.logUtil.putF_3(((("Failed Loaded Class: " + name) + " with: ") + loadedWith), this, this.LOAD_CLASS);
                    }
                    } else {
                        throw jcaught4;
                    }
                }
                loadedWith = "loadClassBytes";
                local classBytes = this.loadClassBytesFromFile_1(name);
                if ((classBytes == null)) {
                    throw ::ClassNotFoundException().jinit_ClassNotFoundException_1(("Bytes not loaded for: " + name));
                }
                myClass = this.defineClass_4(name, classBytes, 0, classBytes.len());
                if ((myClass == null)) {
                    throw ::ClassNotFoundException().jinit_ClassNotFoundException_1(("Class Not Defineable for: " + name));
                }
                ::AbeClassLoader.staticGet_classes().put_2(name, myClass);
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADER)) {
                    this.logUtil.putF_3(((("Already Loaded: " + name) + " with: ") + loadedWith), this, this.LOAD_CLASS);
                }
            }
            this.resolveClass_1(myClass);
            return myClass;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.put_4(("Failure loading: " + name), "AbeClassLoader", this.LOAD_CLASS, e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
}


