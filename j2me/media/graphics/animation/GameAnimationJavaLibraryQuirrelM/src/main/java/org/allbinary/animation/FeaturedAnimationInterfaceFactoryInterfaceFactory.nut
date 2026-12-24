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
// package org.allbinary.animation

::FeaturedAnimationInterfaceFactoryInterfaceFactory <- class(::FeaturedResourceFactory) {
    static jclassname = "FeaturedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "FeaturedAnimationInterfaceFactoryInterfaceFactory"];

    function initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory() {
    }
    function staticGet_INSTANCE() {
        if (::FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::FeaturedAnimationInterfaceFactoryInterfaceFactory);
            if (!("FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE" in ::jstatic)) {
                ::jstatic["FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE"] <- null;
                ::jstatic["FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE"] <- ::FeaturedAnimationInterfaceFactoryInterfaceFactory().jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0();
            }
        }
        return ::jstatic["FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE"];
    }
    function staticSet_INSTANCE(value) {
        if (::FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::FeaturedAnimationInterfaceFactoryInterfaceFactory);
        ::jstatic["FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FeaturedAnimationInterfaceFactoryInterfaceFactory, ["INSTANCE"]);
    }
    

    function jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0() {
        if (::FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::FeaturedAnimationInterfaceFactoryInterfaceFactory);
        ::FeaturedResourceFactory.jinit_FeaturedResourceFactory_0.call(this);
        this.initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::FeaturedAnimationInterfaceFactoryInterfaceFactory.staticGet_INSTANCE();
    }
    

    function getRectangle_1(resource) {
        return this.getRectangleXY_3(resource, 0, 0);
    }
    

    function getRectangleXY_3(resource, x, y) {
        local pointFactory = ::PointFactory.getInstance_0();
        local list = this.getList_0();
        local scale = ::jcall(::GameConfigurationCentral.getInstance_0().SCALE.getValue_0(), "intValue_0");
        local size = this.getList_0().size_0();
        for (local index = 0; (index < size); index++) {
            local featureInterface = list.objectArray[index];
            if (featureInterface.isFeature_0()) {
                local rectangle = featureInterface.getRectangle_1(resource);
                if ((rectangle != ::RectangleFactory.staticGet_SINGLETON())) {
                    return ::Rectangle().jinit_Rectangle_3(pointFactory.createXY_2(x, y), (((::jint(rectangle.getWidth_0() * scale)) >> (1 & 31))), (((::jint(rectangle.getHeight_0() * scale)) >> (1 & 31))));
                }
            }
        }
        throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("No rectangle available for current feature selection or Resource: ").append_1(resource), "toString_0"));
    }
    

    function getProcedural_1(resource) {
        return this.getBasicAnimationInterfaceFactoryInstance_1(resource);
    }
    

    function get_1(resource) {
        return this.getBasicAnimationInterfaceFactoryInstance_1(resource);
    }
    

    function getBasicAnimationInterfaceFactoryInstance_1(resource) {
        local list = this.getList_0();
        local resourceTypeAvailableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = this.getList_0().size_0();
        local featureInterface = null;
        local animationInterfaceFactoryInterface = null;
        for (local index = 0; (index < size); index++) {
            featureInterface = list.objectArray[index];
            if (featureInterface.isFeature_0()) {
                resourceTypeAvailableList.add_1(featureInterface);
                animationInterfaceFactoryInterface = featureInterface.getBasicAnimationInterfaceFactoryInstance_1(resource);
                if ((animationInterfaceFactoryInterface != ::NullAnimationFactory.staticGet_NULL_NOT_FOR_USE_ANIMATION_FACTORY())) {
                    return animationInterfaceFactoryInterface;
                }
            }
        }
        if ((resourceTypeAvailableList.size_0() > 0)) {
            local NO_ANIMATION_AVAILABLE_FROM = "No animation available from: ";
            local FOR_FACTORIES = " factories: ";
            local FOR_RESOURCE = " for Resource: ";
            local HAS_KEY = " has: ";
            local RESOURCES_LABEL = " resources ";
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(NO_ANIMATION_AVAILABLE_FROM);
            stringBuffer.appendint_1(resourceTypeAvailableList.size_0());
            stringBuffer.append_1(::CommonSeps.getInstance_0().FORWARD_SLASH);
            stringBuffer.appendint_1(size);
            stringBuffer.append_1(FOR_FACTORIES);
            local size2 = resourceTypeAvailableList.size_0();
            for (local index = 0; (index < size2); index++) {
                stringBuffer.append_1(::jcall(resourceTypeAvailableList.get_1(index), "toString_0"));
                stringBuffer.append_1(::CommonSeps.getInstance_0().COMMA_SEP);
            }
            stringBuffer.append_1(FOR_RESOURCE);
            stringBuffer.append_1(resource);
            for (local index = 0; (index < size); index++) {
                stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
                featureInterface = list.objectArray[index];
                if (featureInterface.isFeature_0()) {
                    stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", featureInterface));
                    stringBuffer.append_1(HAS_KEY);
                    stringBuffer.appendint_1(featureInterface.getHashtable_0().size_0());
                    stringBuffer.append_1(RESOURCES_LABEL);
                }
            }
            throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
        } else {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            for (local index = 0; (index < size); index++) {
                featureInterface = list.objectArray[index];
                stringBuffer.append_1(::jcall(featureInterface, "toString_0"));
                stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            }
            local result = ::jcall(stringBuffer, "toString_0");
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            throw ::Exception().jinit_Exception_1(::jcall(stringBuffer.append_1("No feature resource type available for Resource: ").append_1(resource).append_1(" Resource Factories Available: ").append_1(result), "toString_0"));
        }
    }
}


