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
// package org.allbinary.game.layer.identification

::GroupLayerManagerListener <- class(::LayerManagerEventListener) {
    static jclassname = "GroupLayerManagerListener";
    static jpackage = "org.allbinary.game.layer.identification";
    static jinterfaces = " ";
    static jclinitstate = [0, "GroupLayerManagerListener"];
    logUtil = null;
    list = null;

    function initFields_GroupLayerManagerListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_SINGLETON() {
        if (::GroupLayerManagerListener.jclinitstate[0] != 3) {
            ::jclinit(::GroupLayerManagerListener);
            if (!("GroupLayerManagerListener.SINGLETON" in ::jstatic)) {
                ::jstatic["GroupLayerManagerListener.SINGLETON"] <- null;
                ::jstatic["GroupLayerManagerListener.SINGLETON"] <- ::GroupLayerManagerListener().jinit_GroupLayerManagerListener_0();
            }
        }
        return ::jstatic["GroupLayerManagerListener.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GroupLayerManagerListener.jclinitstate[0] != 3) ::jclinit(::GroupLayerManagerListener);
        ::jstatic["GroupLayerManagerListener.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GroupLayerManagerListener, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::GroupLayerManagerListener.staticGet_SINGLETON();
    }
    

    function jinit_GroupLayerManagerListener_0() {
        if (::GroupLayerManagerListener.jclinitstate[0] != 3) ::jclinit(::GroupLayerManagerListener);
        ::LayerManagerEventListener.jinit_LayerManagerEventListener_0.call(this);
        this.initFields_GroupLayerManagerListener();
        ::LayerManagerEventHandler.getInstance_0().addListener_1(this);
        return this;
    }
    

    function clear_0() {
        local groupList = null;
        local size = this.list.size_0();
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            groupList = this.list.objectArray[index];
            groupList.clear_0();
        }
    }
    

    function getGroupSizeFromInterface_1(groupInterfaceCompositeInterface) {
        local groupInterfaceArray = groupInterfaceCompositeInterface.getGroupInterface_0();
        return this.getGroupSize_1(groupInterfaceArray[0]);
    }
    

    function getGroupSize_1(groupInterface) {
        local id = ::jint(groupInterface.getGroupId_0());
        return this.getGroupSizeById_1(id);
    }
    

    function getList_1(groupInterface) {
        local id = ::jint(groupInterface.getGroupId_0());
        return this.getListById_1(id);
    }
    

    function getListById_1(groupId) {
        local groupList = this.list.objectArray[groupId];
        return groupList;
    }
    

    function getGroupSizeById_1(groupId) {
        local groupList = this.list.objectArray[groupId];
        local size = groupList.size_0();
        return size;
    }
    

    function areAllOtherGroupsEmpty_1(groupInterface) {
        local id = ::jint(groupInterface.getGroupId_0());
        local size = this.list.size_0();
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            if ((id != index)) {
                local groupSize = this.getGroupSizeById_1(index);
                if ((groupSize != 0)) {
                    this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Group Size: ").appendint_1(groupSize), "toString_0"), this, "areAllOtherGroupsEmpty");
                    return false;
                }
            }
        }
        return true;
    }
    

    function isIdInList_2(id, excludeGroupList) {
        local size = excludeGroupList.size_0();
        local groupInterfaceArray = null;
        local groupInterface = null;
        local groupId = 0;
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            groupInterfaceArray = excludeGroupList.objectArray[index];
            local size2 = groupInterfaceArray.len();
            for (local index2 = 0; (index2 < size2); index2++) {
                groupInterface = groupInterfaceArray[index2];
                groupId = ::jint(groupInterface.getGroupId_0());
                if ((groupId == id)) {
                    return true;
                }
            }
        }
        return false;
    }
    

    function areAllOtherGroupsLessThan_2(excludeGroupList, maxSize) {
        local size = this.list.size_0();
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            if (!this.isIdInList_2(index, excludeGroupList)) {
                local groupSize = this.getGroupSizeById_1(index);
                if ((groupSize >= maxSize)) {
                    return false;
                }
            }
        }
        return true;
    }
    

    function init_1(total) {
        while ((this.list.size_0() <= ::jint(total + 1))) {
            this.list.add_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        }
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onCreateLayerManagerEvent_1(layerManagerEvent) {
        local layerInterface = layerManagerEvent.getLayerInterface_0();
        local groupInterfaceArray = layerInterface.getGroupInterface_0();
        local size = groupInterfaceArray.len();
        local id = 0;
        local groupList = null;
        for (local index = 0; (index < size); index++) {
            id = ::jint(groupInterfaceArray[index].getGroupId_0());
            groupList = this.list.objectArray[id];
            if ((groupList == null)) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("id: ").appendint_1(id), "toString_0"), this, "onCreateLayerManagerEvent");
            }
            if (!::jcall(groupList, "contains_1", layerInterface)) {
                groupList.add_1(layerInterface);
            } else {
            }
        }
    }
    

    function onDeleteLayerManagerEvent_1(layerManagerEvent) {
        local layerInterface = layerManagerEvent.getLayerInterface_0();
        local groupInterfaceArray = layerInterface.getGroupInterface_0();
        local size = groupInterfaceArray.len();
        local id = 0;
        local groupList = null;
        for (local index = 0; (index < size); index++) {
            id = ::jint(groupInterfaceArray[index].getGroupId_0());
            groupList = this.list.objectArray[id];
            groupList.remove_1(layerInterface);
        }
    }
    

    function log_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local GROUP = "Group: ";
        local SPACE = ::CommonSeps.getInstance_0().SPACE;
        local TOTAL_LABEL = ::CommonLabels.getInstance_0().TOTAL_LABEL;
        local size = this.list.size_0();
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            local groupList = this.list.objectArray[index];
            stringBuffer.append_1(GROUP);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(SPACE);
            stringBuffer.append_1(TOTAL_LABEL);
            stringBuffer.appendint_1(groupList.size_0());
            stringBuffer.append_1(SPACE);
        }
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "log");
    }
}


