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
// package org.allbinary.graphics.j2me.workarea.properties

::PropertiesJPanel <- class(::JPanel) {
    static jclassname = "PropertiesJPanel";
    static jpackage = "org.allbinary.graphics.j2me.workarea.properties";
    static jinterfaces = " ";
    rotateJButton = null;
    copyVerticalJButton = null;
    leftJButton = null;
    rotateJPanel = null;
    angleJTextField = null;
    workAreaPropertiesJPanel = null;
    modifierJPanel = null;
    upJButton = null;
    jPanel8 = null;
    downJButton = null;
    jPanel7 = null;
    rightJButton = null;
    copyHorizontalJButton = null;

    function initFields_PropertiesJPanel() {
        this.rotateJButton = null;
        this.copyVerticalJButton = null;
        this.leftJButton = null;
        this.rotateJPanel = null;
        this.angleJTextField = null;
        this.workAreaPropertiesJPanel = null;
        this.modifierJPanel = null;
        this.upJButton = null;
        this.jPanel8 = null;
        this.downJButton = null;
        this.jPanel7 = null;
        this.rightJButton = null;
        this.copyHorizontalJButton = null;
    }
    

    function jinit_PropertiesJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_PropertiesJPanel();
        this.initComponents_0();
        return this;
    }
    

    function set_1(panel) {
        this.workAreaPropertiesJPanel.add_1(panel);
        this.repaint_0();
    }
    

    function initComponents_0() {
        this.workAreaPropertiesJPanel = ::JPanel().jinit_JPanel_0();
        this.modifierJPanel = ::JPanel().jinit_JPanel_0();
        this.copyVerticalJButton = ::JButton().jinit_JButton_0();
        this.copyHorizontalJButton = ::JButton().jinit_JButton_0();
        this.rotateJPanel = ::JPanel().jinit_JPanel_0();
        this.rotateJButton = ::JButton().jinit_JButton_0();
        this.angleJTextField = ::JTextField().jinit_JTextField_0();
        this.jPanel7 = ::JPanel().jinit_JPanel_0();
        this.upJButton = ::JButton().jinit_JButton_0();
        this.downJButton = ::JButton().jinit_JButton_0();
        this.jPanel8 = ::JPanel().jinit_JPanel_0();
        this.leftJButton = ::JButton().jinit_JButton_0();
        this.rightJButton = ::JButton().jinit_JButton_0();
        this.setLayout_1(::GridLayout().jinit_GridLayout_2(2, 1));
        this.workAreaPropertiesJPanel.setLayout_1(::GridLayout().jinit_GridLayout_0());
        this.add_1(this.workAreaPropertiesJPanel);
        this.modifierJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(6, 0));
        this.copyVerticalJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.copyVerticalJButton.setText_1("Copy Vertical");
        this.modifierJPanel.add_1(this.copyVerticalJButton);
        this.copyHorizontalJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.copyHorizontalJButton.setText_1("Copy Horizontal");
        this.modifierJPanel.add_1(this.copyHorizontalJButton);
        this.rotateJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 2));
        this.rotateJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.rotateJButton.setText_1("Rotate");
        this.rotateJPanel.add_1(this.rotateJButton);
        this.angleJTextField.setText_1("Angle");
        this.rotateJPanel.add_1(this.angleJTextField);
        this.modifierJPanel.add_1(this.rotateJPanel);
        this.jPanel7.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 2));
        this.upJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.upJButton.setText_1("Up");
        this.jPanel7.add_1(this.upJButton);
        this.downJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.downJButton.setText_1("Down");
        this.jPanel7.add_1(this.downJButton);
        this.modifierJPanel.add_1(this.jPanel7);
        this.jPanel8.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 2));
        this.leftJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.leftJButton.setText_1("Left");
        this.jPanel8.add_1(this.leftJButton);
        this.rightJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.rightJButton.setText_1("Right");
        this.jPanel8.add_1(this.rightJButton);
        this.modifierJPanel.add_1(this.jPanel8);
        this.add_1(this.modifierJPanel);
    }
}


