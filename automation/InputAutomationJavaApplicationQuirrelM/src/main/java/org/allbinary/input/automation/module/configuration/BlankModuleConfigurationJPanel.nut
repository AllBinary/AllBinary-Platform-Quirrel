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
// package org.allbinary.input.automation.module.configuration

::BlankModuleConfigurationJPanel <- class(::JPanel) {
    static jclassname = "BlankModuleConfigurationJPanel";
    static jpackage = "org.allbinary.input.automation.module.configuration";
    static jinterfaces = " ";
    jLabel1 = null;

    function initFields_BlankModuleConfigurationJPanel() {
        this.jLabel1 = null;
    }
    

    function jinit_BlankModuleConfigurationJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_BlankModuleConfigurationJPanel();
        this.initComponents_0();
        return this;
    }
    

    function initComponents_0() {
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.jLabel1.setText_1("No Configuration Available");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, layout.createSequentialGroup_0().addContainerGap_2(231, ::Short.staticGet_MAX_VALUE()).addComponent_1(this.jLabel1).addGap_3(225, 225, 225)));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.jLabel1).addContainerGap_2(362, ::Short.staticGet_MAX_VALUE())));
    }
}


