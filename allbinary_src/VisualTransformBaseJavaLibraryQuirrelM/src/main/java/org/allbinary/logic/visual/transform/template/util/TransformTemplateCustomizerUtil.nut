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
// package org.allbinary.logic.visual.transform.template.util

::TransformTemplateCustomizerUtil <- class(::JObject) {
    static jclassname = "TransformTemplateCustomizerUtil";
    static jpackage = "org.allbinary.logic.visual.transform.template.util";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformTemplateCustomizerUtil"];
    logUtil = null;
    CUSTOMIZER_NAME = null;
    BODY_VIEWNAMEKEY = null;
    TITLE_VIEWNAMEKEY = null;
    GLOBALS_NEW = null;
    GLOBALS_INSERT = null;
    GLOBALS_DELETE = null;
    GLOBALS_EDIT = null;
    GLOBALS_UPDATE = null;

    function initFields_TransformTemplateCustomizerUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::TransformTemplateCustomizerUtil.jclinitstate[0] != 3) {
            ::jclinit(::TransformTemplateCustomizerUtil);
            if (!("TransformTemplateCustomizerUtil.instance" in ::jstatic)) {
                ::jstatic["TransformTemplateCustomizerUtil.instance"] <- null;
                ::jstatic["TransformTemplateCustomizerUtil.instance"] <- ::TransformTemplateCustomizerUtil().jinit_TransformTemplateCustomizerUtil_0();
            }
        }
        return ::jstatic["TransformTemplateCustomizerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformTemplateCustomizerUtil.jclinitstate[0] != 3) ::jclinit(::TransformTemplateCustomizerUtil);
        ::jstatic["TransformTemplateCustomizerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformTemplateCustomizerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformTemplateCustomizerUtil.staticGet_instance();
    }
    

    function jinit_TransformTemplateCustomizerUtil_0() {
        if (::TransformTemplateCustomizerUtil.jclinitstate[0] != 3) ::jclinit(::TransformTemplateCustomizerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformTemplateCustomizerUtil();
        local commonStrings = ::CommonStrings.getInstance_0();
        local SPACE = ::CommonSeps.getInstance_0().SPACE;
        this.CUSTOMIZER_NAME = (SPACE + ::CustomizerTransformInfoData.staticGet_NAME());
        this.BODY_VIEWNAMEKEY = (SPACE + ::BodyData.getInstance_0().VIEWNAMEKEY);
        this.TITLE_VIEWNAMEKEY = (SPACE + ::TitleData.getInstance_0().VIEWNAMEKEY);
        this.GLOBALS_NEW = (::GLOBALS2.staticGet_NEW() + SPACE);
        this.GLOBALS_INSERT = (commonStrings.INSERT + SPACE);
        this.GLOBALS_DELETE = (commonStrings.DELETE + SPACE);
        this.GLOBALS_EDIT = (::GLOBALS2.staticGet_EDIT() + SPACE);
        this.GLOBALS_UPDATE = (commonStrings.UPDATE + SPACE);
        return this;
    }
    

    function getPageNameHack_2(viewName, storeName) {
        local SPACE = ::CommonSeps.getInstance_0().SPACE;
        local ONE_EMPTY_STRING_ARRAY = ::StringUtil.getInstance_0().ONE_EMPTY_STRING_ARRAY;
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2([(viewName + SPACE)], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([(storeName + SPACE)], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.CUSTOMIZER_NAME], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.BODY_VIEWNAMEKEY], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.TITLE_VIEWNAMEKEY], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.GLOBALS_NEW], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.GLOBALS_INSERT], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.GLOBALS_DELETE], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.GLOBALS_EDIT], ONE_EMPTY_STRING_ARRAY);
        hashMap.put_2([this.GLOBALS_UPDATE], ONE_EMPTY_STRING_ARRAY);
        local replace = null;
        local rootViewName = replace.all_1(viewName);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("RootViewName for ObjectConfig: " + rootViewName), this, "getPageNameHack");
        }
        return rootViewName;
    }
}


