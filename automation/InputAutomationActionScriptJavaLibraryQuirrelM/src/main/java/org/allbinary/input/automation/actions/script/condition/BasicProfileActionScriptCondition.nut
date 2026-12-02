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
// package org.allbinary.input.automation.actions.script.condition

::BasicProfileActionScriptCondition <- class(::ProfileActionScriptItem) {
    static jclassname = "BasicProfileActionScriptCondition";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ProfileActionScriptConditionInterface ";
    logUtil = null;
    profileActionProcessorInterfaceVector = null;
    profileActionConditionInterfaceVector = null;

    function initFields_BasicProfileActionScriptCondition() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.profileActionProcessorInterfaceVector = null;
        this.profileActionConditionInterfaceVector = null;
    }
    

    function jinit_BasicProfileActionScriptCondition_2(label, node) {
        ::ProfileActionScriptItem.jinit_ProfileActionScriptItem_2.call(this, label, node);
        this.initFields_BasicProfileActionScriptCondition();
        this.init_0();
        local nodeList = node.getChildNodes_0();
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local actionItemNode = nodeList.item_1(index);
            if ((actionItemNode.getNodeType_0() == ::Node.staticGet_ELEMENT_NODE())) {
                if ((::jcall(actionItemNode.getNodeName_0(), "compareTo_1", ::GenericProfileActionScriptConditionData.staticGet_NAME()) == 0)) {
                    this.addCondition_1(::ProfileActionScriptConditionFactory.getInstance_1(actionItemNode));
                } else if ((::jcall(actionItemNode.getNodeName_0(), "compareTo_1", ::GenericProfileActionScriptInputData.staticGet_NAME()) == 0)) {
                    this.addProcessor_1(::ProfileActionScriptInputFactory.getInstance_1(actionItemNode));
                } else if ((::jcall(actionItemNode.getNodeName_0(), "compareTo_1", ::GenericProfileActionScriptOutputData.staticGet_NAME()) == 0)) {
                    this.addProcessor_1(::ProfileActionScriptOutputFactory.getInstance_1(actionItemNode));
                }
            }
        }
        return this;
    }
    

    function addProcessorNodes_1(node) {
        local nodeList = node.getChildNodes_0();
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local processorActionItemNode = nodeList.item_1(index);
            if ((::jcall(processorActionItemNode.getNodeName_0(), "compareTo_1", ::GenericProfileActionScriptInputData.staticGet_NAME()) == 0)) {
                this.addProcessor_1(::ProfileActionScriptInputFactory.getInstance_1(processorActionItemNode));
            } else if ((::jcall(processorActionItemNode.getNodeName_0(), "compareTo_1", ::GenericProfileActionScriptOutputData.staticGet_NAME()) == 0)) {
                this.addProcessor_1(::ProfileActionScriptOutputFactory.getInstance_1(processorActionItemNode));
            }
        }
    }
    

    function jinit_BasicProfileActionScriptCondition_1(label) {
        ::ProfileActionScriptItem.jinit_ProfileActionScriptItem_1.call(this, label);
        this.initFields_BasicProfileActionScriptCondition();
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.setProfileActionProcessorInterfaceVector_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        this.setProfileActionConditionInterfaceVector_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        this.getJPopupMenu_0().add_1(this.getConditionJPopupMenu_0());
        this.getJPopupMenu_0().add_1(this.getInputJPopupMenu_0());
        this.getJPopupMenu_0().add_1(this.getOutputJPopupMenu_0());
    }
    

    function getConditionJPopupMenu_0() {
        local jMenu = ::JMenu().jinit_JMenu_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_CONDITION"));
        local jMenuItemColorAt = ::JMenuItem().jinit_JMenuItem_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_COLOR_AT"));
        local jMenuItemAlways = ::JMenuItem().jinit_JMenuItem_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_ALWAYS"));
        local jMenuItemTimeInterval = ::JMenuItem().jinit_JMenuItem_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_TIME_INTERVAL"));
        jMenuItemColorAt.addActionListener_1(this);
        jMenuItemAlways.addActionListener_1(this);
        jMenuItemTimeInterval.addActionListener_1(this);
        jMenu.add_1(jMenuItemColorAt);
        jMenu.add_1(jMenuItemAlways);
        jMenu.add_1(jMenuItemTimeInterval);
        return jMenu;
    }
    

    function getInputJPopupMenu_0() {
        local jMenu = ::JMenu().jinit_JMenu_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_INPUT"));
        local jMenuItemKey = ::JMenuItem().jinit_JMenuItem_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_KEY_INPUT"));
        local jMenuItemMouse = ::JMenuItem().jinit_JMenuItem_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_MOUSE_INPUT"));
        local jMenuItemJoystick = ::JMenuItem().jinit_JMenuItem_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_JOYSTICK_INPUT"));
        jMenuItemKey.addActionListener_1(this);
        jMenuItemMouse.addActionListener_1(this);
        jMenuItemJoystick.addActionListener_1(this);
        jMenu.add_1(jMenuItemKey);
        jMenu.add_1(jMenuItemMouse);
        jMenu.add_1(jMenuItemJoystick);
        return jMenu;
    }
    

    function getOutputJPopupMenu_0() {
        local jMenu = ::JMenu().jinit_JMenu_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_OUTPUT"));
        local jMenuItemImage = ::JMenuItem().jinit_JMenuItem_1(::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_IMAGE_OUTPUT"));
        jMenuItemImage.addActionListener_1(this);
        jMenu.add_1(jMenuItemImage);
        return jMenu;
    }
    

    function addProcessor_1(profileActionProcessorInterface) {
        this.logUtil.putF_3(this.commonStrings.START, this, "addInput");
        this.getProfileActionProcessorInterfaceVector_0().add_1(profileActionProcessorInterface);
        this.add_1(profileActionProcessorInterface);
    }
    

    function removeProcessor_1(profileActionProcessorInterface) {
        this.logUtil.putF_3(this.commonStrings.START, this, "removeInput");
        this.getProfileActionProcessorInterfaceVector_0().remove_1(profileActionProcessorInterface);
        this.remove_1(profileActionProcessorInterface);
    }
    

    function removeCondition_1(profileActionScriptNodeInterface) {
        this.logUtil.putF_3(this.commonStrings.START, this, "removeCondition");
        this.getProfileActionConditionInterfaceVector_0().remove_1(profileActionScriptNodeInterface);
        this.remove_1(profileActionScriptNodeInterface);
    }
    

    function addCondition_1(profileActionScriptNodeInterface) {
        this.logUtil.putF_3(this.commonStrings.START, this, "addCondition");
        this.getProfileActionConditionInterfaceVector_0().add_1(profileActionScriptNodeInterface);
        this.add_1(profileActionScriptNodeInterface);
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::GenericProfileActionScriptConditionData.staticGet_NAME());
        local profileActionConditionInterfaceVector = this.getProfileActionConditionInterfaceVector_0();
        local size = profileActionConditionInterfaceVector.size_0();
        for (local index = 0; (index < size); index++) {
            local profileActionConditionInterface = profileActionConditionInterfaceVector.get_1(index);
            node.appendChild_1(profileActionConditionInterface.toXmlNode_1(document));
        }
        local profileActionProcessorInterfaceVector = this.getProfileActionProcessorInterfaceVector_0();
        local size2 = profileActionProcessorInterfaceVector.size_0();
        for (local index = 0; (index < size2); index++) {
            local profileActionProcessorInterface = profileActionProcessorInterfaceVector.get_1(index);
            node.appendChild_1(profileActionProcessorInterface.toXmlNode_1(document));
        }
        return node;
    }
    

    function getProfileActionConditionInterfaceVector_0() {
        return this.profileActionConditionInterfaceVector;
    }
    

    function setProfileActionConditionInterfaceVector_1(profileActionConditionInterfaceVector) {
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector;
    }
    

    function actionPerformed_1(actionEvent) {
        try {
            ::ProfileActionScriptItem.actionPerformed_1.call(this, actionEvent);
            if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptCondition, "DELETE")) == 0)) {
                if (::jinstanceof(this.getParent_0(), "ProfileActionScriptNodeInterface")) {
                    local profileActionScriptNodeInterface = this.getParent_0();
                    profileActionScriptNodeInterface.removeCondition_1(this);
                    ::JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0();
                }
            } else if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_COLOR_AT")) == 0)) {
                this.addCondition_1(::ColorAtActionScriptCondition().jinit_ColorAtActionScriptCondition_0());
                this.updateTree_0();
            } else if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_ALWAYS")) == 0)) {
                this.addCondition_1(::AlwaysActionScriptCondition().jinit_AlwaysActionScriptCondition_0());
                this.updateTree_0();
            } else if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_TIME_INTERVAL")) == 0)) {
                this.addCondition_1(::TimeIntervalActionScriptCondition().jinit_TimeIntervalActionScriptCondition_0());
                this.updateTree_0();
            } else if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_KEY_INPUT")) == 0)) {
                this.addProcessor_1(::KeyboardActionScriptInput().jinit_KeyboardActionScriptInput_0());
                this.updateTree_0();
            } else if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_MOUSE_INPUT")) == 0)) {
                this.addProcessor_1(::MouseActionScriptInput().jinit_MouseActionScriptInput_0());
                this.updateTree_0();
            } else if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::jinheritedstatic(::BasicProfileActionScriptCondition, "NEW_IMAGE_OUTPUT")) == 0)) {
                this.addProcessor_1(::ImageActionScriptOutput().jinit_ImageActionScriptOutput_0());
                this.updateTree_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Error", this, "actionPerformed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getProfileActionProcessorInterfaceVector_0() {
        return this.profileActionProcessorInterfaceVector;
    }
    

    function setProfileActionProcessorInterfaceVector_1(profileActionProcessorInterfaceVector) {
        this.profileActionProcessorInterfaceVector = profileActionProcessorInterfaceVector;
    }
    

    function updateTree_0() {
        ::JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0();
        local treePath = ::TreePath().jinit_TreePath_1(this);
        ::JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().getActionScriptJTree_0().expandPath_1(treePath);
    }
    

    function shouldProcess_1(frame) {
        local profileActionConditionInterfaceVector = this.getProfileActionConditionInterfaceVector_0();
        local size = profileActionConditionInterfaceVector.size_0();
        for (local index = 0; (index < size); index++) {
            local profileActionScriptConditionInterface = profileActionConditionInterfaceVector.get_1(index);
            if (!profileActionScriptConditionInterface.shouldProcess_1(frame)) {
                return false;
            }
        }
        return true;
    }
    

    function process_1(frame) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Start - Processing ").appendint_1(this.getProfileActionProcessorInterfaceVector_0().size_0()).append_1(" inputs"), "toString_0"), this, this.commonStrings.PROCESS);
        local profileActionProcessorInterfaceVector = this.getProfileActionProcessorInterfaceVector_0();
        local size = profileActionProcessorInterfaceVector.size_0();
        for (local index = 0; (index < size); index++) {
            local profileActionScriptProcessorInterface = profileActionProcessorInterfaceVector.get_1(index);
            profileActionScriptProcessorInterface.process_1(frame);
        }
    }
}


