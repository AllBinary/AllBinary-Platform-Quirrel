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
// package org.allbinary.media.image.filter

//TWB - replace with file visitor version
::ImageFileFilter <- class(::FileFilter) {
    static jclassname = "ImageFileFilter";
    static jpackage = "org.allbinary.media.image.filter";
    static jinterfaces = " ";

    function initFields_ImageFileFilter() {
    }

    function jinit_ImageFileFilter_0() {
        ::FileFilter.jinit_FileFilter_0.call(this);
        this.initFields_ImageFileFilter();
        return this;
    }
    

    function accept_1(f) {
        if (f.isDirectory_0()) {
            return true;
        }
        local s = ::jcall(f, "getName_0");
        local i = ::jcall(s, "lastIndexOf_1", '.');
        if (((i > 0) && (i < ::jint(::jcall(s, "length_0") - 1)))) {
            local ext = ::jcall(::jcall(s, "substring_1", ::jint(i + 1)), "toLowerCase_0");
            if ((::jcall(ext, "equals_1", "jpg") || ::jcall(ext, "equals_1", "jpeg"))) {
                return true;
            }
        }
        return false;
    }
    

    function getDescription_0() {
        return "Accepts .jpg and .jpeg files";
    }
}


