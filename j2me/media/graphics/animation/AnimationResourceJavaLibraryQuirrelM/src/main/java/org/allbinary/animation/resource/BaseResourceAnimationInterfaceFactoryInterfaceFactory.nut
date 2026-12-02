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
// package org.allbinary.animation.resource

::BaseResourceAnimationInterfaceFactoryInterfaceFactory <- class(::JObject) {
    static jclassname = "BaseResourceAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.resource";
    static jinterfaces = " FeatureResourceAnimationInterfaceFactoryInterface ";
    logUtil = null;
    commonStrings = null;
    hashtable = null;
    rectangleHashtable = null;
    rectangleArrayOfArraysHashtable = null;
    name = null;
    initialized = false;

    function initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        this.initialized = false;
    }
    

    function jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(name, hashtable, rectangleHashtable, rectangleArrayHashtable) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory();
        this.hashtable = hashtable;
        this.rectangleHashtable = rectangleHashtable;
        this.rectangleArrayOfArraysHashtable = rectangleArrayHashtable;
        this.name = name;
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function init_1(level) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Available List of Animations: ").append_1(::jcall(this.hashtable, "toString_0")), "toString_0"), this, commonStrings.INIT);
        this.setInitialized_1(true);
    }
    

    function initImageCache_2(imageCache, level) {
    }
    

    function add_2(resource, animationInterfaceFactoryInterface) {
        if (this.hashtable.containsKey_1(resource)) {
            throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Resource Already Created: ").append_1(resource), "toString_0"));
        }
        this.hashtable.put_2(resource, animationInterfaceFactoryInterface);
    }
    

    function getBasicAnimationInterfaceFactoryInstance_1(resource) {
        local basicAnimationInterfaceFactoryInterfaceCanBeNull = this.hashtable.get_1(resource);
        if ((basicAnimationInterfaceFactoryInterfaceCanBeNull == null)) {
            return ::NullAnimationFactory.staticGet_NULL_NOT_FOR_USE_ANIMATION_FACTORY();
        }
        return basicAnimationInterfaceFactoryInterfaceCanBeNull;
    }
    

    function getRectangle_1(resource) {
        local rectangleCanBeNull = this.rectangleHashtable.get_1(resource);
        if ((rectangleCanBeNull == null)) {
            return ::RectangleFactory.staticGet_SINGLETON();
        }
        return rectangleCanBeNull;
    }
    

    function addRectangle_2(resource, rectangle) {
        this.rectangleHashtable.put_2(resource, rectangle);
    }
    

    function getRectangleArrayOfArrays_1(resource) {
        local valueCanBeNull = this.rectangleArrayOfArraysHashtable.get_1(resource);
        if ((valueCanBeNull != null)) {
            local rectangleArrayOfArrays = valueCanBeNull;
            return rectangleArrayOfArrays;
        } else {
            return ::RectangleFactory.staticGet_ARRAY_OF_ARRAYS();
        }
    }
    

    function addRectangleArrayOfArrays_2(resource, rectangleArrayOfArrays) {
        this.rectangleArrayOfArraysHashtable.put_2(resource, rectangleArrayOfArrays);
    }
    

    function isFeature_0() {
        return false;
    }
    

    function isLoadingLevel_1(level) {
        local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
        if ((level == resourceLoadingLevelFactory.LOAD_ALL.getLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(::jgetclass(this), "getName_0")).append_1(::CommonSeps.getInstance_0().SEMICOLON).append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.name), "toString_0");
    }
    

    function getHashtable_0() {
        return this.hashtable;
    }
    

    function getRectangleHashtable_0() {
        return this.rectangleHashtable;
    }
    

    function getRectangleArrayOfArraysHashtable_0() {
        return this.rectangleArrayOfArraysHashtable;
    }
    

    function setInitialized_1(initialized) {
        this.initialized = initialized;
    }
    

    function isInitialized_0() {
        return this.initialized;
    }
}


