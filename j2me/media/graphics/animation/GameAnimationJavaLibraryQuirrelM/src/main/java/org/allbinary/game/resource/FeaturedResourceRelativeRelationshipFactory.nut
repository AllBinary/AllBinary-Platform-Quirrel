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
// package org.allbinary.game.resource

::FeaturedResourceRelativeRelationshipFactory <- class(::FeaturedResourceFactory) {
    static jclassname = "FeaturedResourceRelativeRelationshipFactory";
    static jpackage = "org.allbinary.game.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "FeaturedResourceRelativeRelationshipFactory"];
    basicArrayListUtil = null;

    function initFields_FeaturedResourceRelativeRelationshipFactory() {
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
    }
    function staticGet_INSTANCE() {
        if (::FeaturedResourceRelativeRelationshipFactory.jclinitstate[0] != 3) {
            ::jclinit(::FeaturedResourceRelativeRelationshipFactory);
            if (!("FeaturedResourceRelativeRelationshipFactory.INSTANCE" in ::jstatic)) {
                ::jstatic["FeaturedResourceRelativeRelationshipFactory.INSTANCE"] <- null;
                ::jstatic["FeaturedResourceRelativeRelationshipFactory.INSTANCE"] <- ::FeaturedResourceRelativeRelationshipFactory().jinit_FeaturedResourceRelativeRelationshipFactory_0();
            }
        }
        return ::jstatic["FeaturedResourceRelativeRelationshipFactory.INSTANCE"];
    }
    function staticSet_INSTANCE(value) {
        if (::FeaturedResourceRelativeRelationshipFactory.jclinitstate[0] != 3) ::jclinit(::FeaturedResourceRelativeRelationshipFactory);
        ::jstatic["FeaturedResourceRelativeRelationshipFactory.INSTANCE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FeaturedResourceRelativeRelationshipFactory, ["INSTANCE"]);
    }
    

    function jinit_FeaturedResourceRelativeRelationshipFactory_0() {
        if (::FeaturedResourceRelativeRelationshipFactory.jclinitstate[0] != 3) ::jclinit(::FeaturedResourceRelativeRelationshipFactory);
        ::FeaturedResourceFactory.jinit_FeaturedResourceFactory_0.call(this);
        this.initFields_FeaturedResourceRelativeRelationshipFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::FeaturedResourceRelativeRelationshipFactory.staticGet_INSTANCE();
    }
    

    function getRelativeRelationshipList_2(resource, layer) {
        local featureReleaseList = this.getList_0();
        local size = this.getList_0().size_0();
        for (local index = 0; (index < size); index++) {
            local featureInterface = featureReleaseList.objectArray[index];
            if (featureInterface.isFeature_0()) {
                local list = featureInterface.getResourceRelativeRelationshipList_1(resource);
                if ((list != this.basicArrayListUtil.getImmutableInstance_0())) {
                    return this.duplicate_2(list, layer);
                }
            }
        }
        throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Not available for current feature selection or Resource: ").append_1(resource), "toString_0"));
    }
    

    function duplicate_2(list, layer) {
        local pointFactory = ::PointFactory.getInstance_0();
        local newList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local relativeRelationship = list.objectArray[index];
            newList.add_1(::RelativeLayerRelationship().jinit_RelativeLayerRelationship_3(layer, pointFactory.createXY_2(relativeRelationship.getX_0(), relativeRelationship.getY_0()), ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0()));
        }
        return newList;
    }
}


