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
// package org.allbinary.string

::CommonSeps <- class(::JObject) {
    static jclassname = "CommonSeps";
    static jpackage = "org.allbinary.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "CommonSeps"];
    NEW_LINE = null;
    SEMICOLON = null;
    EQUALS = null;
    SPACE = null;
    COMMA = null;
    COLON = null;
    PERIOD = null;
    UNDERSCORE = null;
    COLON_SEP = null;
    COMMA_SEP = null;
    PARENTHESIS_OPEN = null;
    PARENTHESIS_CLOSE = null;
    BRACE_OPEN = null;
    BRACE_CLOSE = null;
    BRACKET_OPEN = null;
    BRACKET_CLOSE = null;
    DASH = null;
    PERCENT = null;
    AMPERSAND = null;
    FORWARD_SLASH = null;
    BACK_SLASH = null;
    QUESTION = null;
    QUOTE = null;
    QUOTE_END = null;
    COMMENT = null;
    INDENT = null;

    function initFields_CommonSeps() {
        this.NEW_LINE = "\n";
        this.SEMICOLON = ";";
        this.EQUALS = "=";
        this.SPACE = " ";
        this.COMMA = ",";
        this.COLON = ":";
        this.PERIOD = ".";
        this.UNDERSCORE = "_";
        this.COLON_SEP = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.COLON).append_1(this.SPACE), "toString_0");
        this.COMMA_SEP = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.COMMA).append_1(this.SPACE), "toString_0");
        this.PARENTHESIS_OPEN = "(";
        this.PARENTHESIS_CLOSE = ")";
        this.BRACE_OPEN = "{";
        this.BRACE_CLOSE = "}";
        this.BRACKET_OPEN = "[";
        this.BRACKET_CLOSE = "]";
        this.DASH = "-";
        this.PERCENT = "%";
        this.AMPERSAND = "&";
        this.FORWARD_SLASH = "/";
        this.BACK_SLASH = "\\";
        this.QUESTION = "?";
        this.QUOTE = "\"";
        this.QUOTE_END = "\",";
        this.COMMENT = "//";
        this.INDENT = "    ";
    }

    function jinit_CommonSeps_0() {
        if (::CommonSeps.jclinitstate[0] != 3) ::jclinit(::CommonSeps);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommonSeps();
        return this;
    }
    function staticGet_instance() {
        if (::CommonSeps.jclinitstate[0] != 3) {
            ::jclinit(::CommonSeps);
            if (!("CommonSeps.instance" in ::jstatic)) {
                ::jstatic["CommonSeps.instance"] <- null;
                ::jstatic["CommonSeps.instance"] <- ::CommonSeps().jinit_CommonSeps_0();
            }
        }
        return ::jstatic["CommonSeps.instance"];
    }
    function staticSet_instance(value) {
        if (::CommonSeps.jclinitstate[0] != 3) ::jclinit(::CommonSeps);
        ::jstatic["CommonSeps.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommonSeps, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CommonSeps.staticGet_instance();
    }
}


