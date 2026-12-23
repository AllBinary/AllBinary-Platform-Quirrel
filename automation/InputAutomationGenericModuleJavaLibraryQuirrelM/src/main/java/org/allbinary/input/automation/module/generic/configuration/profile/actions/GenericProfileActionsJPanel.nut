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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions

::GenericProfileActionsJPanel <- class(::JPanel) {
    static jclassname = "GenericProfileActionsJPanel";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    genericProfileActions = null;
    genericProfileActionJPanel = null;
    blankGenericProfileActionJPanel = null;
    deleteActionJButton = null;
    genericProfileActionsJList = null;
    genericProfileActionsJPanel = null;
    genericProfileActionsJScrollPane = null;
    newActionJButton = null;
    newProfileActionJDialog = null;
    newProfileActionJLabel = null;
    newProfileActionJTextField = null;
    okNewProfileActionJButton = null;
    saveJButton = null;

    function initFields_GenericProfileActionsJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GenericProfileActionsJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_GenericProfileActionsJPanel();
        this.initComponents_0();
        return this;
    }
    

    function initComponents_0() {
        this.newProfileActionJDialog = ::JDialog().jinit_JDialog_0();
        this.newProfileActionJLabel = ::JLabel().jinit_JLabel_0();
        this.okNewProfileActionJButton = ::JButton().jinit_JButton_0();
        this.newProfileActionJTextField = ::JTextField().jinit_JTextField_0();
        this.genericProfileActionsJPanel = ::JPanel().jinit_JPanel_0();
        this.genericProfileActionsJScrollPane = ::JScrollPane().jinit_JScrollPane_0();
        this.genericProfileActionsJList = ::JList().jinit_JList_0();
        this.newActionJButton = ::JButton().jinit_JButton_0();
        this.deleteActionJButton = ::JButton().jinit_JButton_0();
        this.saveJButton = ::JButton().jinit_JButton_0();
        this.blankGenericProfileActionJPanel = ::JPanel().jinit_JPanel_0();
        this.newProfileActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(250, 150));
        this.newProfileActionJDialog.setResizable_1(false);
        this.newProfileActionJLabel.setText_1("New Action Name");
        this.okNewProfileActionJButton.setText_1("Ok");
        this.okNewProfileActionJButton.addActionListener_1(::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1(this));
        local newProfileActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.newProfileActionJDialog.getContentPane_0());
        this.newProfileActionJDialog.getContentPane_0().setLayout_1(newProfileActionJDialogLayout);
        newProfileActionJDialogLayout.setHorizontalGroup_1(newProfileActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGroup_1(newProfileActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(93, 93, 93).addComponent_1(this.okNewProfileActionJButton)).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(75, 75, 75).addComponent_1(this.newProfileActionJLabel)).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(29, 29, 29).addComponent_4(this.newProfileActionJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 178, ::GroupLayout.staticGet_PREFERRED_SIZE()))).addContainerGap_2(34, ::Short.staticGet_MAX_VALUE())));
        newProfileActionJDialogLayout.setVerticalGroup_1(newProfileActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, newProfileActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.newProfileActionJLabel).addGap_3(21, 21, 21).addComponent_4(this.newProfileActionJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 20, ::Short.staticGet_MAX_VALUE()).addComponent_1(this.okNewProfileActionJButton).addContainerGap_0()));
        this.genericProfileActionsJPanel.setPreferredSize_1(::Dimension().jinit_Dimension_2(10000, 10000));
        this.genericProfileActionsJList.addListSelectionListener_1(::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1(this));
        this.genericProfileActionsJScrollPane.setViewportView_1(this.genericProfileActionsJList);
        this.newActionJButton.setText_1("New");
        this.newActionJButton.addActionListener_1(::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1(this));
        this.deleteActionJButton.setText_1("Delete");
        this.deleteActionJButton.addActionListener_1(::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1(this));
        this.saveJButton.setText_1("Save");
        this.saveJButton.addActionListener_1(::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1(this));
        this.blankGenericProfileActionJPanel.setMinimumSize_1(::Dimension().jinit_Dimension_2(500, 300));
        local blankGenericProfileActionJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.blankGenericProfileActionJPanel);
        this.blankGenericProfileActionJPanel.setLayout_1(blankGenericProfileActionJPanelLayout);
        blankGenericProfileActionJPanelLayout.setHorizontalGroup_1(blankGenericProfileActionJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 500, ::Short.staticGet_MAX_VALUE()));
        blankGenericProfileActionJPanelLayout.setVerticalGroup_1(blankGenericProfileActionJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 296, ::Short.staticGet_MAX_VALUE()));
        local genericProfileActionsJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.genericProfileActionsJPanel);
        this.genericProfileActionsJPanel.setLayout_1(genericProfileActionsJPanelLayout);
        genericProfileActionsJPanelLayout.setHorizontalGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_4(this.genericProfileActionsJScrollPane, ::GroupLayout.staticGet_PREFERRED_SIZE(), 95, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.blankGenericProfileActionJPanel, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())).addGroup_1(genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_1(this.newActionJButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.deleteActionJButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.saveJButton).addContainerGap_0()));
        genericProfileActionsJPanelLayout.setVerticalGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(genericProfileActionsJPanelLayout.createSequentialGroup_0().addGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.newActionJButton).addComponent_1(this.deleteActionJButton).addComponent_1(this.saveJButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_2(::GroupLayout.staticGet_Alignment().LEADING, false).addComponent_4(this.blankGenericProfileActionJPanel, 0, 296, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.genericProfileActionsJScrollPane, ::GroupLayout.staticGet_DEFAULT_SIZE(), 296, ::Short.staticGet_MAX_VALUE())).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(this.genericProfileActionsJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 596, ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.genericProfileActionsJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 336, ::GroupLayout.staticGet_PREFERRED_SIZE()));
    }
    

    function setModel_0() {
        local defaultListModelHelper = this.getGenericProfileActions_0().getDefaultListModelHelper_0();
        if ((defaultListModelHelper.getListModel_0().getSize_0() > 0)) {
            this.genericProfileActionsJList.setModel_1(defaultListModelHelper.getListModel_0());
        }
    }
    

    function saveJButtonActionPerformed_1(evt) {
        try {
            this.getGenericProfileActions_0().save_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "saveJButtonActionPerformed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function updateProfileActionUI_1(profileActionNameString) {
        this.blankGenericProfileActionJPanel.removeAll_0();
        if ((profileActionNameString != null)) {
            local genericProfileAction = this.getGenericProfileActions_0().getAction_1(profileActionNameString);
            this.setGenericProfileActionJPanel_1(::GenericProfileActionJPanel().jinit_GenericProfileActionJPanel_0());
            this.getGenericProfileActionJPanel_0().setGenericProfileAction_1(genericProfileAction);
            this.getGenericProfileActionJPanel_0().updateProfileActionUI_0();
            local layout = this.blankGenericProfileActionJPanel.getLayout_0();
            layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 395, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.getGenericProfileActionJPanel_0(), ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
            layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 256, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.getGenericProfileActionJPanel_0(), ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
            this.logUtil.putF_3("Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged");
        }
    }
    

    function genericProfileActionsJListValueChanged_1(evt) {
        try {
            local profileActionNameString = this.genericProfileActionsJList.getSelectedValue_0();
            this.updateProfileActionUI_1(profileActionNameString);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "genericProfileActionsJListValueChanged", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function okNewProfileActionJButtonActionPerformed_1(evt) {
        try {
            local newActionName = this.newProfileActionJTextField.getText_0();
            this.getGenericProfileActions_0().add_1(newActionName);
            this.setModel_0();
            this.genericProfileActionsJList.setSelectedValue_2(newActionName, true);
            this.newProfileActionJDialog.setVisible_1(false);
            this.updateProfileActionUI_1(newActionName);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "okNewProfileActionJButtonActionPerformed", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function deleteActionJButtonActionPerformed_1(evt) {
        try {
            local anyType = this.genericProfileActionsJList.getSelectedValues_0();
            for (local index = 0; (index < anyType.len()); index++) {
                local nextSelectedValueString = anyType[index];
                this.getGenericProfileActions_0().remove_1(nextSelectedValueString);
            }
            this.selectFirstElement_0();
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "deleteActionJButtonActionPerformed", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function selectFirstElement_0() {
        this.setModel_0();
        if ((this.genericProfileActionsJList.getModel_0().getSize_0() > 0)) {
            this.genericProfileActionsJList.setSelectedValue_2(this.genericProfileActionsJList.getModel_0().getElementAt_1(0), true);
            this.updateProfileActionUI_1(this.genericProfileActionsJList.getModel_0().getElementAt_1(0));
        } else {
            this.blankGenericProfileActionJPanel.removeAll_0();
            this.blankGenericProfileActionJPanel.repaint_0();
        }
    }
    

    function getGenericProfileActionJPanel_0() {
        return this.genericProfileActionJPanel;
    }
    

    function setGenericProfileActionJPanel_1(genericProfileActionJPanel) {
        this.genericProfileActionJPanel = genericProfileActionJPanel;
    }
    

    function getGenericProfileActions_0() {
        return this.genericProfileActions;
    }
    

    function setGenericProfileActions_1(genericProfileActions) {
        this.genericProfileActions = genericProfileActions;
    }
    

    function newActionJButtonActionPerformed_1(evt) {
        this.newProfileActionJDialog.setVisible_1(true);
    }
}

::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okNewProfileActionJButtonActionPerformed_1(evt);
        }
}

::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ListSelectionListener ";
    jouter = null;

    function initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function valueChanged_1(evt) {
            this.jouter.genericProfileActionsJListValueChanged_1(evt);
        }
}

::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.newActionJButtonActionPerformed_1(evt);
        }
}

::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.deleteActionJButtonActionPerformed_1(evt);
        }
}

::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5() {
            ;
    }
        

        function jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.saveJButtonActionPerformed_1(evt);
        }
}


