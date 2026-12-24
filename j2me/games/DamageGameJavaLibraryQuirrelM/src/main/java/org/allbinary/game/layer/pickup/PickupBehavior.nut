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
// package org.allbinary.game.layer.pickup

::PickupBehavior <- class(::JObject) {
    static jclassname = "PickupBehavior";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " PickupBehaviorInterface ";
    static jclinitstate = [0, "PickupBehavior"];
    logUtil = null;
    countedIndex = 0;
    ownerLayerInterface = null;

    function initFields_PickupBehavior() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    function staticGet_NULL_PICKUP_BEHAVIOR() {
        if (::PickupBehavior.jclinitstate[0] != 3) {
            ::jclinit(::PickupBehavior);
            if (!("PickupBehavior.NULL_PICKUP_BEHAVIOR" in ::jstatic)) {
                ::jstatic["PickupBehavior.NULL_PICKUP_BEHAVIOR"] <- null;
                ::jstatic["PickupBehavior.NULL_PICKUP_BEHAVIOR"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["PickupBehavior.NULL_PICKUP_BEHAVIOR"];
    }
    function staticSet_NULL_PICKUP_BEHAVIOR(value) {
        if (::PickupBehavior.jclinitstate[0] != 3) ::jclinit(::PickupBehavior);
        ::jstatic["PickupBehavior.NULL_PICKUP_BEHAVIOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PickupBehavior, ["NULL_PICKUP_BEHAVIOR"]);
    }
    

    function getNullInstance_0() {
        if (::PickupBehavior.jclinitstate[0] != 3) ::jclinit(::PickupBehavior);
        if ((::PickupBehavior.staticGet_NULL_PICKUP_BEHAVIOR() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::PickupBehavior.staticSet_NULL_PICKUP_BEHAVIOR(::PickupBehavior().jinit_PickupBehavior_2(::CollidableCompositeLayer.getNullInstance_0(), 0));
        }
        return ::PickupBehavior.staticGet_NULL_PICKUP_BEHAVIOR();
    }
    

    function jinit_PickupBehavior_2(ownerLayerInterface, countedIndex) {
        if (::PickupBehavior.jclinitstate[0] != 3) ::jclinit(::PickupBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PickupBehavior();
        this.ownerLayerInterface = ownerLayerInterface;
        this.countedIndex = countedIndex;
        return this;
    }
    

    function doPickup_1(pickupProcessorInterface) {
        try {
            local healthInterfaceCompositeInterface = this.ownerLayerInterface;
            if (healthInterfaceCompositeInterface.getHealthInterface_0().isAlive_0()) {
                pickupProcessorInterface.process_1(this.ownerLayerInterface);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "doPickup", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doPickupLayer_1(pickupLayerInterface) {
        try {
            local pickedUpLayerInterfaceFactoryInterface = pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface_0();
            local pickedUpLayerType = pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0();
            local pickedUpLayerTypeFactory = ::PickedUpLayerTypeFactory.getInstance_0();
            if (((((pickedUpLayerType == pickedUpLayerTypeFactory.BEAM) || (pickedUpLayerType == pickedUpLayerTypeFactory.MINE)) || (pickedUpLayerType == pickedUpLayerTypeFactory.PROJECTILE)) || (pickedUpLayerType == pickedUpLayerTypeFactory.ENHANCEMENT))) {
                this.add_1(pickedUpLayerInterfaceFactoryInterface);
            } else if ((pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0() == pickedUpLayerTypeFactory.PART)) {
                local collidableDestroyableDamageableLayer = this.ownerLayerInterface;
                collidableDestroyableDamageableLayer.addPart_1(pickedUpLayerInterfaceFactoryInterface);
            } else if ((pickedUpLayerType == pickedUpLayerTypeFactory.NONE)) {
            } else {
                local pickupProcessorInterface = pickedUpLayerInterfaceFactoryInterface;
                this.doPickup_1(pickupProcessorInterface);
            }
            pickupLayerInterface.setPickedUp_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, "doPickup", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function add_1(countedPickedUpLayerInterfaceFactoryInterface) {
        local partIndex = ::jint(countedPickedUpLayerInterfaceFactoryInterface.getId_0() + this.countedIndex);
        this.addAt_2(countedPickedUpLayerInterfaceFactoryInterface, partIndex);
    }
    

    function addAt_2(countedPickedUpLayerInterfaceFactoryInterface, partIndex) {
        local collidableDestroyableDamageableLayer = this.ownerLayerInterface;
        local countedLayerInterfaceFactory = collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[partIndex];
        countedLayerInterfaceFactory.setTotal_1(::jint(countedLayerInterfaceFactory.getTotal_0() + countedPickedUpLayerInterfaceFactoryInterface.getTotal_0()));
    }
    

    function getFirstAvailableCountedLayerInterfaceFactory_1(pickedUpLayerTypeArray) {
        local collidableDestroyableDamageableLayer = this.ownerLayerInterface;
        local partInterfaceArray = collidableDestroyableDamageableLayer.getPartInterfaceArray_0();
        local size = partInterfaceArray.len();
        local nextCountedLayerInterfaceFactory = null;
        local countedPickedUpLayerInterfaceFactory = null;
        for (local index = this.countedIndex; (index < size); index++) {
            nextCountedLayerInterfaceFactory = collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[index];
            countedPickedUpLayerInterfaceFactory = nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0();
            for (local index2 = pickedUpLayerTypeArray.len(); ((--index2 == -2147483649 ? (index2 += 4294967296) : index2) >= 0); ) {
                if ((countedPickedUpLayerInterfaceFactory.getPickedUpLayerType_0() == pickedUpLayerTypeArray[index2])) {
                    if ((nextCountedLayerInterfaceFactory.getTotal_0() > 0)) {
                        return nextCountedLayerInterfaceFactory;
                    }
                }
            }
        }
        return ::CountedLayerInterfaceFactoryPart.staticGet_NULL_COUNTED_LAYER_INTERFACE_FACTORY();
    }
    

    function getCountedLayerInterfaceFactoryForSlot_1(slotIndex) {
        local currentSlot = 0;
        local collidableDestroyableDamageableLayer = this.ownerLayerInterface;
        local partInterfaceArray = collidableDestroyableDamageableLayer.getPartInterfaceArray_0();
        local size = partInterfaceArray.len();
        local nextCountedLayerInterfaceFactory = null;
        for (local index = this.countedIndex; (index < size); index++) {
            nextCountedLayerInterfaceFactory = collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[index];
            if ((nextCountedLayerInterfaceFactory.getTotal_0() > 0)) {
                if ((currentSlot == slotIndex)) {
                    return nextCountedLayerInterfaceFactory;
                } else {
                    currentSlot += (currentSlot != 2147483647 ? 1 : -4294967295);
                }
            }
        }
        return ::CountedLayerInterfaceFactoryPart.staticGet_NULL_COUNTED_LAYER_INTERFACE_FACTORY();
    }
    

    function getCountedIndex_0() {
        return this.countedIndex;
    }
}


