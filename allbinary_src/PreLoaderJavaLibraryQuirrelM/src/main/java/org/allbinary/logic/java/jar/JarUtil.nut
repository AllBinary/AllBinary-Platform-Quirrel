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
// package org.allbinary.logic.java.jar

::JarUtil <- class(::JObject) {
    static jclassname = "JarUtil";
    static jpackage = "org.allbinary.logic.java.jar";
    static jinterfaces = " ";
    jarURL = null;

    function initFields_JarUtil() {
        ;
    }
    

    function jinit_JarUtil_1(jarURL) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_JarUtil();
        this.jarURL = jarURL;
        return this;
    }
    

    function show_0() {
        local cache = ::jnewarray(1024, 0);
        try {
            local conn = this.jarURL.openConnection_0();
            local jis = ::JarInputStream().jinit_JarInputStream_1(conn.getInputStream_0());
            while (true) {
                local entry = jis.getNextJarEntry_0();
                if ((entry != null)) {
                    if (!entry.isDirectory_0()) {
                        local offset = 0;
                        local i = 0;
                        while (true) {
                            let jloopTestN67391 = (((function() { local jassign = jis.read_3(cache, offset, ::jint(cache.len() - offset)); i = jassign; return jassign; }).call(this)) != ::jint(-1));
                            if (!jloopTestN67391) break;
                            offset = ::jint(offset + i);
                            if ((offset >= cache.len())) {
                                local newcache = ::jnewarray(::jint(cache.len() + 1024), 0);
                                ::System.arraycopy_5(cache, 0, newcache, 0, cache.len());
                                cache = newcache;
                            }
                        }
                        local tmp = ::jnewarray(offset, 0);
                        ::System.arraycopy_5(cache, 0, tmp, 0, offset);
                        ::System.staticGet_out().println_1(::jcall(entry, "getName_0"));
                    }
                } else {
                    break;
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "IOException")) {
                local ex = jcaught0;
            ::System.staticGet_err().println_1(ex);
            ex.printStackTrace_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function main_1(args) {
        ::JarUtil().jinit_JarUtil_1(::URL().jinit_URL_1("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")).show_0();
    }
}


