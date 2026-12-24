/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.data.tree.dom

::URIResolverStrings <- class(::JObject) {
    static jclassname = "URIResolverStrings";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";
    static jclinitstate = [0, "URIResolverStrings"];
    IMPORT_URL = null;
    ATTEMPT = null;
    BASE = null;
    NEW_PATH = null;
    NOTE = null;
    URL_GLOBAL = null;
    REQUIRED_EXTENSION = null;
    RESOLVE = null;

    function initFields_URIResolverStrings() {
        this.IMPORT_URL = "/{import url}";
        this.ATTEMPT = "attempt to use xsl:import: href=";
        this.BASE = "\nBase= ";
        this.NEW_PATH = "\nNew path= ";
        this.NOTE = "\nNote: ";
        this.URL_GLOBAL = " is a urlglobal";
        this.REQUIRED_EXTENSION = "\nRequired Extension: ";
        this.RESOLVE = "resolve";
    }

    function jinit_URIResolverStrings_0() {
        if (::URIResolverStrings.jclinitstate[0] != 3) ::jclinit(::URIResolverStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_URIResolverStrings();
        return this;
    }
    function staticGet_instance() {
        if (::URIResolverStrings.jclinitstate[0] != 3) {
            ::jclinit(::URIResolverStrings);
            if (!("URIResolverStrings.instance" in ::jstatic)) {
                ::jstatic["URIResolverStrings.instance"] <- null;
                ::jstatic["URIResolverStrings.instance"] <- ::URIResolverStrings().jinit_URIResolverStrings_0();
            }
        }
        return ::jstatic["URIResolverStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::URIResolverStrings.jclinitstate[0] != 3) ::jclinit(::URIResolverStrings);
        ::jstatic["URIResolverStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::URIResolverStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::URIResolverStrings.staticGet_instance();
    }
}


