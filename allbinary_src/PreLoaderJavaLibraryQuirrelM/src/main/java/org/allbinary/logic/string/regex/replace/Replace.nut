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
// package org.allbinary.logic.string.regex.replace

::Replace <- class(::JObject) {
    static jclassname = "Replace";
    static jpackage = "org.allbinary.logic.string.regex.replace";
    static jinterfaces = " ";
    logUtil = null;
    j2seUtil = null;
    REPLACERS_ = null;
    ALL = null;
    FOUND_KEY = null;
    hashMap = null;

    function initFields_Replace() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.j2seUtil = ::J2SEUtil.getInstance_0();
        this.REPLACERS_ = "Replacers: ";
        this.ALL = "all";
        this.FOUND_KEY = "found key total: ";
        ;
    }
    

    // jquirrel overload: String String
    function jinit_Replace_2_jo1(key, value) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Replace();
        this.hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        this.hashMap.put_2([key], [value]);
        return this;
    }
    

    // jquirrel overload: [] []
    function jinit_Replace_2_jo2(keys, values) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Replace();
        this.hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        this.hashMap.put_2(keys, values);
        return this;
    }

    // Quirrel: Java overloads of jinit_Replace_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_Replace_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "String String")) return this.jinit_Replace_2_jo1(jarg0, jarg1);
        return this.jinit_Replace_2_jo2(jarg0, jarg1);
    }
    

    function jinit_Replace_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Replace();
        this.hashMap = hashMap;
        return this;
    }
    

    function all_1(replace) {
        return this.upTo_2(replace, ::Integer.staticGet_MIN_VALUE());
    }
    

    function upTo_2(replace, total) {
        local newStringBuffer = ::StringMaker().jinit_StringMaker_0();
        local totalNumberOfReplaces = 0;
        local keys = null;
        local values = null;
        local keyArray = this.j2seUtil.getHashMapAsArray_1(this.hashMap);
        local size = keyArray.len();
        for (local index2 = 0; (index2 < size); index2++) {
            keys = keyArray[index2];
            values = this.hashMap.get_1(keys);
            local foundTotal = 0;
            local index = 0;
            local nextKey = null;
            local end = 0;
            local nextSecondKey = null;
            local begin2 = 0;
            while ((index < ::jcall(replace, "length_0"))) {
                local begin = ::jcall(replace, "indexOf_2", keys[0], index);
                if ((begin != ::jint(-1))) {
                    foundTotal++;
                    if (((foundTotal % 100) == 0)) {
                        ::System.staticGet_out().println_1((this.FOUND_KEY + ::jstr(foundTotal)));
                    }
                    nextKey = keys[0];
                    end = ::jint(begin + ::jcall(nextKey, "length_0"));
                    newStringBuffer.delete_2(0, ::jcall(newStringBuffer, "length_0"));
                    newStringBuffer.append_1(::jcall(replace, "substring_2", 0, begin));
                    newStringBuffer.append_1(values[0]);
                    index = ::jcall(newStringBuffer, "length_0");
                    newStringBuffer.append_1(::jcall(replace, "substring_2", end, ::jcall(replace, "length_0")));
                    replace = ::jcall(newStringBuffer, "toString_0");
                    if ((keys.len() > 1)) {
                        nextSecondKey = keys[1];
                        begin2 = ::jcall(replace, "indexOf_2", nextSecondKey, index);
                        if ((begin2 != ::jint(-1))) {
                            local end2 = ::jint(begin2 + ::jcall(nextSecondKey, "length_0"));
                            newStringBuffer.delete_2(0, ::jcall(newStringBuffer, "length_0"));
                            newStringBuffer.append_1(::jcall(replace, "substring_2", 0, begin2));
                            newStringBuffer.append_1(values[1]);
                            index = ::jcall(newStringBuffer, "length_0");
                            newStringBuffer.append_1(::jcall(replace, "substring_2", end2, ::jcall(replace, "length_0")));
                            replace = ::jcall(newStringBuffer, "toString_0");
                        }
                    }
                    totalNumberOfReplaces += (totalNumberOfReplaces != 2147483647 ? 1 : -4294967295);
                    if (((total != ::Integer.staticGet_MIN_VALUE()) && (totalNumberOfReplaces >= total))) {
                        break;
                    }
                } else {
                    break;
                }
            }
        }
        if ((totalNumberOfReplaces > 0)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().REPLACE)) {
                this.logUtil.putF_3(("Total Number Of Replaces: " + ::jstr(totalNumberOfReplaces)), this, this.ALL);
            }
        }
        return replace;
    }
    

    function line_1(replace) {
        local newStringBuffer = ::StringMaker().jinit_StringMaker_0();
        local totalNumberOfReplaces = 0;
        local key = null;
        local value = null;
        local keyArray = this.j2seUtil.getHashMapAsArray_1(this.hashMap);
        local size = keyArray.len();
        for (local index2 = 0; (index2 < size); index2++) {
            key = keyArray[index2];
            value = this.hashMap.get_1(key);
            local index = 0;
            while ((index < ::jcall(replace, "length_0"))) {
                newStringBuffer.delete_2(0, ::jcall(newStringBuffer, "length_0"));
                local begin = ::jcall(replace, "indexOf_2", key, index);
                if ((begin != ::jint(-1))) {
                    ::System.staticGet_out().println_1(this.FOUND_KEY);
                    local end = ::jint(::jcall(replace, "indexOf_2", '\n', ::jint(begin + ::jcall(key, "length_0"))) + 1);
                    if ((end >= 0)) {
                        newStringBuffer.append_1(::jcall(replace, "substring_2", 0, begin));
                        index = ::jcall(newStringBuffer, "length_0");
                        newStringBuffer.append_1(::jcall(replace, "substring_2", end, ::jcall(replace, "length_0")));
                        replace = ::jcall(newStringBuffer, "toString_0");
                        totalNumberOfReplaces += (totalNumberOfReplaces != 2147483647 ? 1 : -4294967295);
                    }
                } else {
                    break;
                }
            }
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().REPLACE)) {
            this.logUtil.putF_3(("Total Number Of Replaces: " + ::jstr(totalNumberOfReplaces)), this, this.ALL);
        }
        return replace;
    }
    

    function main_1(args) {
        try {
            local stringUtil = ::StringUtil.getInstance_0();
            local appUrlGlobals = ::AppUrlGlobals().jinit_AppUrlGlobals_0();
            appUrlGlobals.setWebappPath_1("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools");
            ::URLGLOBALS.init_1(appUrlGlobals);
            local testString = "\"super gun\" big tank \"goodgunriflegun";
            local replace = ::Replace().jinit_Replace_2("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz");
            ::System.staticGet_out().println_1(("Old String: " + testString));
            testString = replace.all_1(testString);
            ::System.staticGet_out().println_1(("New String: " + testString));
            local replaceCat = ::Replace().jinit_Replace_2("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", stringUtil.EMPTY_STRING);
            testString = replaceCat.all_1(testString);
            ::System.staticGet_out().println_1(("New String: " + testString));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            } else {
                throw jcaught0;
            }
        }
    }
}


