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
// package org.allbinary.input.automation.actions.script

::ProfileActionScriptItem <- class(::DefaultMutableTreeNode) {
    static jclassname = "ProfileActionScriptItem";
    static jpackage = "org.allbinary.input.automation.actions.script";
    static jinterfaces = " ProfileActionScriptItemInterface ActionListener ";
    logUtil = null;
    commonStrings = null;
    jPopupMenu = null;

    function initFields_ProfileActionScriptItem() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.jPopupMenu = null;
    }
    function staticGet_EDIT() {
        if (!("ProfileActionScriptItem.EDIT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.EDIT"] <- null;
            ::jstatic["ProfileActionScriptItem.EDIT"] <- "Edit";
        }
        return ::jstatic["ProfileActionScriptItem.EDIT"];
    }
    function staticSet_EDIT(value) {
        ::jstatic["ProfileActionScriptItem.EDIT"] <- value;
        return value;
    };
    function staticGet_DELETE() {
        if (!("ProfileActionScriptItem.DELETE" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.DELETE"] <- null;
            ::jstatic["ProfileActionScriptItem.DELETE"] <- "Delete";
        }
        return ::jstatic["ProfileActionScriptItem.DELETE"];
    }
    function staticSet_DELETE(value) {
        ::jstatic["ProfileActionScriptItem.DELETE"] <- value;
        return value;
    };
    function staticGet_NEW_CONDITION() {
        if (!("ProfileActionScriptItem.NEW_CONDITION" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_CONDITION"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_CONDITION"] <- "New Condition";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_CONDITION"];
    }
    function staticSet_NEW_CONDITION(value) {
        ::jstatic["ProfileActionScriptItem.NEW_CONDITION"] <- value;
        return value;
    };
    function staticGet_NEW_INPUT() {
        if (!("ProfileActionScriptItem.NEW_INPUT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_INPUT"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_INPUT"] <- "New Input";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_INPUT"];
    }
    function staticSet_NEW_INPUT(value) {
        ::jstatic["ProfileActionScriptItem.NEW_INPUT"] <- value;
        return value;
    };
    function staticGet_NEW_OUTPUT() {
        if (!("ProfileActionScriptItem.NEW_OUTPUT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_OUTPUT"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_OUTPUT"] <- "New Output";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_OUTPUT"];
    }
    function staticSet_NEW_OUTPUT(value) {
        ::jstatic["ProfileActionScriptItem.NEW_OUTPUT"] <- value;
        return value;
    };
    function staticGet_NEW_COLOR_AT() {
        if (!("ProfileActionScriptItem.NEW_COLOR_AT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_COLOR_AT"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_COLOR_AT"] <- "Color At";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_COLOR_AT"];
    }
    function staticSet_NEW_COLOR_AT(value) {
        ::jstatic["ProfileActionScriptItem.NEW_COLOR_AT"] <- value;
        return value;
    };
    function staticGet_NEW_TIME_INTERVAL() {
        if (!("ProfileActionScriptItem.NEW_TIME_INTERVAL" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_TIME_INTERVAL"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_TIME_INTERVAL"] <- "Time Interval";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_TIME_INTERVAL"];
    }
    function staticSet_NEW_TIME_INTERVAL(value) {
        ::jstatic["ProfileActionScriptItem.NEW_TIME_INTERVAL"] <- value;
        return value;
    };
    function staticGet_NEW_ALWAYS() {
        if (!("ProfileActionScriptItem.NEW_ALWAYS" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_ALWAYS"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_ALWAYS"] <- "Always On/Off";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_ALWAYS"];
    }
    function staticSet_NEW_ALWAYS(value) {
        ::jstatic["ProfileActionScriptItem.NEW_ALWAYS"] <- value;
        return value;
    };
    function staticGet_NEW_KEY_INPUT() {
        if (!("ProfileActionScriptItem.NEW_KEY_INPUT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_KEY_INPUT"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_KEY_INPUT"] <- "Key";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_KEY_INPUT"];
    }
    function staticSet_NEW_KEY_INPUT(value) {
        ::jstatic["ProfileActionScriptItem.NEW_KEY_INPUT"] <- value;
        return value;
    };
    function staticGet_NEW_MOUSE_INPUT() {
        if (!("ProfileActionScriptItem.NEW_MOUSE_INPUT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_MOUSE_INPUT"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_MOUSE_INPUT"] <- "Mouse";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_MOUSE_INPUT"];
    }
    function staticSet_NEW_MOUSE_INPUT(value) {
        ::jstatic["ProfileActionScriptItem.NEW_MOUSE_INPUT"] <- value;
        return value;
    };
    function staticGet_NEW_JOYSTICK_INPUT() {
        if (!("ProfileActionScriptItem.NEW_JOYSTICK_INPUT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_JOYSTICK_INPUT"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_JOYSTICK_INPUT"] <- "Joystick";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_JOYSTICK_INPUT"];
    }
    function staticSet_NEW_JOYSTICK_INPUT(value) {
        ::jstatic["ProfileActionScriptItem.NEW_JOYSTICK_INPUT"] <- value;
        return value;
    };
    function staticGet_NEW_IMAGE_OUTPUT() {
        if (!("ProfileActionScriptItem.NEW_IMAGE_OUTPUT" in ::jstatic)) {
            ::jstatic["ProfileActionScriptItem.NEW_IMAGE_OUTPUT"] <- null;
            ::jstatic["ProfileActionScriptItem.NEW_IMAGE_OUTPUT"] <- "Image";
        }
        return ::jstatic["ProfileActionScriptItem.NEW_IMAGE_OUTPUT"];
    }
    function staticSet_NEW_IMAGE_OUTPUT(value) {
        ::jstatic["ProfileActionScriptItem.NEW_IMAGE_OUTPUT"] <- value;
        return value;
    };
    

    function jinit_ProfileActionScriptItem_2(label, node) {
        ::DefaultMutableTreeNode.jinit_DefaultMutableTreeNode_1.call(this, label);
        this.initFields_ProfileActionScriptItem();
        this.init_0();
        this.logUtil.putF_3(("Label: " + label), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function jinit_ProfileActionScriptItem_1(label) {
        ::DefaultMutableTreeNode.jinit_DefaultMutableTreeNode_1.call(this, label);
        this.initFields_ProfileActionScriptItem();
        this.init_0();
        this.logUtil.putF_3(("Label: " + label), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function init_0() {
        this.setJPopupMenu_1(::JPopupMenu().jinit_JPopupMenu_0());
        local jMenuItemEdit = ::JMenuItem().jinit_JMenuItem_1(::ProfileActionScriptItem.staticGet_EDIT());
        local jMenuItemDelete = ::JMenuItem().jinit_JMenuItem_1(::ProfileActionScriptItem.staticGet_DELETE());
        jMenuItemEdit.addActionListener_1(this);
        jMenuItemDelete.addActionListener_1(this);
        this.getJPopupMenu_0().add_1(jMenuItemEdit);
        this.getJPopupMenu_0().add_1(jMenuItemDelete);
    }
    

    function process_1(frame) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getJPopupMenu_0() {
        return this.jPopupMenu;
    }
    

    function showDialog_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function actionPerformed_1(actionEvent) {
        if ((::jcall(actionEvent.getActionCommand_0(), "compareTo_1", ::ProfileActionScriptItem.staticGet_EDIT()) == 0)) {
            this.showDialog_0();
        }
    }
    

    function setJPopupMenu_1(jPopupMenu) {
        this.jPopupMenu = jPopupMenu;
    }
}


