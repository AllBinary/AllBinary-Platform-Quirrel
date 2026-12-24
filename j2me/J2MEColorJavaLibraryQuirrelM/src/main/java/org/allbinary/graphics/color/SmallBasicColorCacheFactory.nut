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
// package org.allbinary.graphics.color

::SmallBasicColorCacheFactory <- class(::JObject) {
    static jclassname = "SmallBasicColorCacheFactory";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "SmallBasicColorCacheFactory"];
    SIZE = 0;
    INDEX_TO_COLOR = null;
    BASIC_COLOR_ARRAY = null;
    colorIndex = 0;

    function initFields_SmallBasicColorCacheFactory() {
        this.SIZE = 255;
        this.INDEX_TO_COLOR = ::jnewarray(this.SIZE, 0);
        this.BASIC_COLOR_ARRAY = ::jnewarray(this.SIZE, null);
        this.colorIndex = 0;
    }
    function staticGet_instance() {
        if (::SmallBasicColorCacheFactory.jclinitstate[0] != 3) {
            ::jclinit(::SmallBasicColorCacheFactory);
            if (!("SmallBasicColorCacheFactory.instance" in ::jstatic)) {
                ::jstatic["SmallBasicColorCacheFactory.instance"] <- null;
                ::jstatic["SmallBasicColorCacheFactory.instance"] <- ::SmallBasicColorCacheFactory().jinit_SmallBasicColorCacheFactory_0();
            }
        }
        return ::jstatic["SmallBasicColorCacheFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SmallBasicColorCacheFactory.jclinitstate[0] != 3) ::jclinit(::SmallBasicColorCacheFactory);
        ::jstatic["SmallBasicColorCacheFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SmallBasicColorCacheFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SmallBasicColorCacheFactory.staticGet_instance();
    }
    

    function jinit_SmallBasicColorCacheFactory_0() {
        if (::SmallBasicColorCacheFactory.jclinitstate[0] != 3) ::jclinit(::SmallBasicColorCacheFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SmallBasicColorCacheFactory();
        return this;
    }
    

    function add_1(basicDefaultColor) {
        this.BASIC_COLOR_ARRAY[this.colorIndex] = basicDefaultColor;
        { let jix1 = this.colorIndex; this.INDEX_TO_COLOR[jix1] = ::jcall(basicDefaultColor, "intValue_0") };
        this.colorIndex += (this.colorIndex != 2147483647 ? 1 : -4294967295);
    }
    

    function getAndOrCreate_1(colorAsInt) {
        local basicColor = null;
        for (local index = 0; (index < this.SIZE); index++) {
            if ((this.INDEX_TO_COLOR[index] == colorAsInt)) {
                return this.BASIC_COLOR_ARRAY[index];
            }
        }
        local ALPHA_MASK = ::jint(0xFF000000);
        basicColor = ::BasicColorFactory.getInstance_0().createInstanceAN_3((colorAsInt & ALPHA_MASK), (colorAsInt & 0x00FFFFFF), ::StringUtil.getInstance_0().EMPTY_STRING);
        this.add_1(basicColor);
        return basicColor;
    }
}


