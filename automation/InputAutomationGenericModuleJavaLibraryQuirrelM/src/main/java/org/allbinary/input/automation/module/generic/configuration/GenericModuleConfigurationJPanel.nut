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
// package org.allbinary.input.automation.module.generic.configuration

::GenericModuleConfigurationJPanel <- class(::JPanel) {
    static jclassname = "GenericModuleConfigurationJPanel";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " GenericModuleConfigurationInterface ";
    logUtil = null;
    stringUtil = null;
    commonStrings = null;
    genericProfiles = null;
    selectedGenericProfile = null;
    blankGenericProfileActionsJPanel = null;
    buttonGroup2 = null;
    captureComparisonJCheckBox = null;
    captureMotionAnalysisJCheckBox = null;
    deleteProfileJButton = null;
    genericJTabbedPane = null;
    genericProfilesJList = null;
    genericProfilesJPanel = null;
    genericProfilesJScrollPane = null;
    jLabel1 = null;
    jLabel2 = null;
    jLabel3 = null;
    jPanel1 = null;
    newProfileJButton = null;
    newProfileJDialog = null;
    newProfileNameJLabel = null;
    newProfileNameJTextField = null;
    okNewProfileJButton = null;
    savedCaptureJRadioButton = null;
    screenCaptureJRadioButton = null;

    function initFields_GenericModuleConfigurationJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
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
    

    function jinit_GenericModuleConfigurationJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_GenericModuleConfigurationJPanel();
        this.initComponents_0();
        this.setGenericProfiles_1(::GenericProfiles().jinit_GenericProfiles_1(::GenericProfiles.staticGet_DEFAULT_FILE()));
        this.selectFirstElement_0();
        return this;
    }
    

    function initComponents_0() {
        this.newProfileJDialog = ::JDialog().jinit_JDialog_0();
        this.okNewProfileJButton = ::JButton().jinit_JButton_0();
        this.newProfileNameJLabel = ::JLabel().jinit_JLabel_0();
        this.newProfileNameJTextField = ::JTextField().jinit_JTextField_0();
        this.buttonGroup2 = ::ButtonGroup().jinit_ButtonGroup_0();
        this.genericJTabbedPane = ::JTabbedPane().jinit_JTabbedPane_0();
        this.genericProfilesJPanel = ::JPanel().jinit_JPanel_0();
        this.genericProfilesJScrollPane = ::JScrollPane().jinit_JScrollPane_0();
        this.genericProfilesJList = ::JList().jinit_JList_0();
        this.newProfileJButton = ::JButton().jinit_JButton_0();
        this.deleteProfileJButton = ::JButton().jinit_JButton_0();
        this.jPanel1 = ::JPanel().jinit_JPanel_0();
        this.screenCaptureJRadioButton = ::JRadioButton().jinit_JRadioButton_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.savedCaptureJRadioButton = ::JRadioButton().jinit_JRadioButton_0();
        this.captureMotionAnalysisJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.captureComparisonJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.jLabel3 = ::JLabel().jinit_JLabel_0();
        this.blankGenericProfileActionsJPanel = ::JPanel().jinit_JPanel_0();
        this.newProfileJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(250, 150));
        this.newProfileJDialog.setResizable_1(false);
        this.okNewProfileJButton.setText_1("Ok");
        this.okNewProfileJButton.addActionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1(this));
        this.newProfileNameJLabel.setText_1("New Profile Name");
        local newProfileJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.newProfileJDialog.getContentPane_0());
        this.newProfileJDialog.getContentPane_0().setLayout_1(newProfileJDialogLayout);
        newProfileJDialogLayout.setHorizontalGroup_1(newProfileJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGroup_1(newProfileJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1(this.newProfileNameJLabel)).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(30, 30, 30).addComponent_4(this.newProfileNameJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 180, ::GroupLayout.staticGet_PREFERRED_SIZE())).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(100, 100, 100).addComponent_1(this.okNewProfileJButton))).addContainerGap_2(35, ::Short.staticGet_MAX_VALUE())));
        newProfileJDialogLayout.setVerticalGroup_1(newProfileJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(10, 10, 10).addComponent_1(this.newProfileNameJLabel).addGap_3(16, 16, 16).addComponent_4(this.newProfileNameJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addGap_3(20, 20, 20).addComponent_1(this.okNewProfileJButton)));
        this.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(400, 300));
        this.setPreferredSize_1(::Dimension().jinit_Dimension_2(700, 700));
        this.genericJTabbedPane.setToolTipText_1(this.stringUtil.EMPTY_STRING);
        this.genericJTabbedPane.setMinimumSize_1(::Dimension().jinit_Dimension_2(800, 600));
        this.genericProfilesJPanel.setMinimumSize_1(::Dimension().jinit_Dimension_2(400, 300));
        this.genericProfilesJPanel.setPreferredSize_1(::Dimension().jinit_Dimension_2(0, 0));
        this.genericProfilesJList.addListSelectionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1(this));
        this.genericProfilesJScrollPane.setViewportView_1(this.genericProfilesJList);
        this.newProfileJButton.setText_1("New");
        this.newProfileJButton.setToolTipText_1("Creates a new profile");
        this.newProfileJButton.addActionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1(this));
        this.deleteProfileJButton.setText_1("Delete");
        this.deleteProfileJButton.setToolTipText_1("Deletes the selected profile");
        this.deleteProfileJButton.addActionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1(this));
        this.jPanel1.setPreferredSize_1(::Dimension().jinit_Dimension_2(1000, 100));
        this.screenCaptureJRadioButton.setText_1("Screen Captures");
        this.screenCaptureJRadioButton.setToolTipText_1("Records the screen into memory for logical processing");
        this.screenCaptureJRadioButton.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.screenCaptureJRadioButton.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.screenCaptureJRadioButton.addActionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1(this));
        this.jLabel1.setText_1("Profile Options");
        this.jLabel2.setText_1("Process From:");
        this.savedCaptureJRadioButton.setText_1("Saved Images");
        this.savedCaptureJRadioButton.setToolTipText_1("Loads images from files for logical processing.  Usually for debugging your profile actions");
        this.savedCaptureJRadioButton.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.savedCaptureJRadioButton.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.savedCaptureJRadioButton.addActionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1(this));
        this.captureMotionAnalysisJCheckBox.setText_1("Motion Analysis");
        this.captureMotionAnalysisJCheckBox.setToolTipText_1("Uses image comparison and contraints to locate moving objects");
        this.captureMotionAnalysisJCheckBox.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.addActionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1(this));
        this.captureComparisonJCheckBox.setText_1("Comparison");
        this.captureComparisonJCheckBox.setToolTipText_1("Compares the last two input images for multi image logic");
        this.captureComparisonJCheckBox.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.captureComparisonJCheckBox.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.captureComparisonJCheckBox.addActionListener_1(::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1(this));
        this.jLabel3.setText_1("Image Processing:");
        this.jLabel3.setToolTipText_1("Turns on/off various extended image processing");
        local jPanel1Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout_1(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.screenCaptureJRadioButton).addComponent_1(this.jLabel1).addComponent_1(this.jLabel2).addComponent_1(this.savedCaptureJRadioButton).addComponent_1(this.captureMotionAnalysisJCheckBox).addComponent_1(this.captureComparisonJCheckBox).addComponent_1(this.jLabel3)).addContainerGap_2(22, ::Short.staticGet_MAX_VALUE())));
        jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel2).addGap_3(7, 7, 7).addComponent_1(this.screenCaptureJRadioButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.savedCaptureJRadioButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel3).addGap_3(7, 7, 7).addComponent_1(this.captureComparisonJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.captureMotionAnalysisJCheckBox).addContainerGap_2(106, ::Short.staticGet_MAX_VALUE())));
        local genericProfilesJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.genericProfilesJPanel);
        this.genericProfilesJPanel.setLayout_1(genericProfilesJPanelLayout);
        genericProfilesJPanelLayout.setHorizontalGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_1(this.newProfileJButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.deleteProfileJButton)).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_4(this.genericProfilesJScrollPane, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), 119, ::Short.staticGet_MAX_VALUE()))).addContainerGap_0()));
        genericProfilesJPanelLayout.setVerticalGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.newProfileJButton).addComponent_1(this.deleteProfileJButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), 246, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.genericProfilesJScrollPane, ::GroupLayout.staticGet_DEFAULT_SIZE(), 246, ::Short.staticGet_MAX_VALUE()))));
        this.genericJTabbedPane.addTab_2("Profiles", this.genericProfilesJPanel);
        local blankGenericProfileActionsJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.blankGenericProfileActionsJPanel);
        this.blankGenericProfileActionsJPanel.setLayout_1(blankGenericProfileActionsJPanelLayout);
        blankGenericProfileActionsJPanelLayout.setHorizontalGroup_1(blankGenericProfileActionsJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 395, ::Short.staticGet_MAX_VALUE()));
        blankGenericProfileActionsJPanelLayout.setVerticalGroup_1(blankGenericProfileActionsJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 275, ::Short.staticGet_MAX_VALUE()));
        this.genericJTabbedPane.addTab_2("Actions", this.blankGenericProfileActionsJPanel);
        this.add_1(this.genericJTabbedPane);
    }
    

    function savedCaptureJRadioButtonActionPerformed_1(evt) {
        try {
            if (this.savedCaptureJRadioButton.isSelected_0()) {
                this.logUtil.putF_3("Selected", this, "savedCaptureJRadioButtonActionPerformed");
                this.getSelectedGenericProfile_0().add_1(::GenericProfileDataWorkerType.staticGet_SAVED_CAPTURE());
                this.getSelectedGenericProfile_0().remove_1(::GenericProfileDataWorkerType.staticGet_SCREEN_CAPTURE());
                this.screenCaptureJRadioButton.setSelected_1(false);
                this.getGenericProfiles_0().save_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "savedCaptureJRadioButtonActionPerformed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function screenCaptureJRadioButtonActionPerformed_1(evt) {
        try {
            if (this.screenCaptureJRadioButton.isSelected_0()) {
                this.logUtil.putF_3("Selected", this, "screenCaptureJRadioButtonActionPerformed");
                this.getSelectedGenericProfile_0().add_1(::GenericProfileDataWorkerType.staticGet_SCREEN_CAPTURE());
                this.getSelectedGenericProfile_0().remove_1(::GenericProfileDataWorkerType.staticGet_SAVED_CAPTURE());
                this.savedCaptureJRadioButton.setSelected_1(false);
                this.getGenericProfiles_0().save_0();
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "screenCaptureJRadioButtonActionPerformed", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function captureMotionAnalysisJCheckBoxActionPerformed_1(evt) {
        try {
            if (this.captureMotionAnalysisJCheckBox.isSelected_0()) {
                this.getSelectedGenericProfile_0().add_1(::GenericProfileDataWorkerType.staticGet_MOTION());
            } else {
                this.getSelectedGenericProfile_0().remove_1(::GenericProfileDataWorkerType.staticGet_MOTION());
            }
            this.getGenericProfiles_0().save_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function captureComparisonJCheckBoxActionPerformed_1(evt) {
        try {
            if (this.captureComparisonJCheckBox.isSelected_0()) {
                this.getSelectedGenericProfile_0().add_1(::GenericProfileDataWorkerType.staticGet_COMPARISON());
            } else {
                this.getSelectedGenericProfile_0().remove_1(::GenericProfileDataWorkerType.staticGet_COMPARISON());
            }
            this.getGenericProfiles_0().save_0();
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function updateProfileUI_1(profileNameString) {
        this.getBlankGenericProfileActionsJPanel_0().removeAll_0();
        if ((profileNameString != null)) {
            local genericProfileActionsJPanel = ::GenericProfileActionsJPanel().jinit_GenericProfileActionsJPanel_0();
            this.setSelectedGenericProfile_1(this.getGenericProfiles_0().get_1(profileNameString));
            this.getSelectedGenericProfile_0().setGenericProfileActions_1(::GenericProfileActions().jinit_GenericProfileActions_2(genericProfileActionsJPanel, profileNameString));
            genericProfileActionsJPanel.setGenericProfileActions_1(this.getSelectedGenericProfile_0().getGenericProfileActions_0());
            genericProfileActionsJPanel.selectFirstElement_0();
            local layout = this.getBlankGenericProfileActionsJPanel_0().getLayout_0();
            layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 395, ::Short.staticGet_MAX_VALUE()).addComponent_4(genericProfileActionsJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
            layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 256, ::Short.staticGet_MAX_VALUE()).addComponent_4(genericProfileActionsJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
            this.updateProfileOptions_0();
            this.logUtil.putF_3("Setting Configuration Profile JPanel", this, "updateProfileUI");
        } else {
            this.logUtil.putF_3("Null Configuration Profile", this, "updateProfileUI");
        }
    }
    

    function selectFirstElement_0() {
        this.genericProfilesJList.setModel_1(this.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0());
        if ((this.genericProfilesJList.getModel_0().getSize_0() > 0)) {
            this.genericProfilesJList.setSelectedValue_2(this.genericProfilesJList.getModel_0().getElementAt_1(0), true);
            this.updateProfileUI_1(this.genericProfilesJList.getModel_0().getElementAt_1(0));
        }
    }
    

    function updateProfileOptions_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "updateProfileOptions");
        local genericProfile = this.getSelectedGenericProfile_0();
        local vector = genericProfile.getGenericProfileDataWorkerTypeVector_0();
        this.screenCaptureJRadioButton.setSelected_1(false);
        this.savedCaptureJRadioButton.setSelected_1(false);
        this.captureComparisonJCheckBox.setSelected_1(false);
        this.captureMotionAnalysisJCheckBox.setSelected_1(false);
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local genericProfileDataWorkerType = vector.get_1(index);
            this.logUtil.putF_3(((::jcall(genericProfile, "getName_0") + " has GenericProfileDataWorkerType: ") + ::jcall(genericProfileDataWorkerType, "toString_0")), this, "updateProfileOptions");
            if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_SCREEN_CAPTURE())) {
                this.logUtil.putF_3("Screen Capture Selected", this, "updateProfileOptions");
                this.screenCaptureJRadioButton.setSelected_1(true);
            } else if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_SAVED_CAPTURE())) {
                this.logUtil.putF_3("Saved Capture Selected", this, "updateProfileOptions");
                this.savedCaptureJRadioButton.setSelected_1(true);
            } else if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_COMPARISON())) {
                this.logUtil.putF_3("Checking Comparison Box", this, "updateProfileOptions");
                this.captureComparisonJCheckBox.setSelected_1(true);
            } else if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_MOTION())) {
                this.logUtil.putF_3("Checking Motion Box", this, "updateProfileOptions");
                this.captureMotionAnalysisJCheckBox.setSelected_1(true);
            }
        }
        if ((!this.screenCaptureJRadioButton.isSelected_0() && !this.savedCaptureJRadioButton.isSelected_0())) {
            this.screenCaptureJRadioButton.setSelected_1(true);
            this.getSelectedGenericProfile_0().add_1(::GenericProfileDataWorkerType.staticGet_SCREEN_CAPTURE());
        }
        this.logUtil.putF_3(this.commonStrings.END, this, "updateProfileOptions");
    }
    

    function getBlankGenericProfileActionsJPanel_0() {
        return this.blankGenericProfileActionsJPanel;
    }
    

    function setBlankGenericProfileActionsJPanel_1(blankGenericProfileActionsJPanel) {
        this.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel;
    }
    

    function getGenericProfiles_0() {
        return this.genericProfiles;
    }
    

    function setGenericProfiles_1(genericProfiles) {
        this.genericProfiles = genericProfiles;
    }
    

    function getSelectedGenericProfile_0() {
        return this.selectedGenericProfile;
    }
    

    function setSelectedGenericProfile_1(selectedGenericProfile) {
        this.selectedGenericProfile = selectedGenericProfile;
    }
    

    function genericProfilesJListValueChanged_1(evt) {
        try {
            local profileNameString = this.genericProfilesJList.getSelectedValue_0();
            this.updateProfileUI_1(profileNameString);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "genericProfilesJListValueChanged", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function deleteProfileJButtonActionPerformed_1(evt) {
        try {
            local anyType = this.genericProfilesJList.getSelectedValues_0();
            for (local index = 0; (index < anyType.len()); index++) {
                local nextSelectedValueString = anyType[index];
                this.getGenericProfiles_0().remove_1(nextSelectedValueString);
            }
            this.selectFirstElement_0();
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "deleteProfileJButtonActionPerformed", e);
            } else {
                throw jcaught5;
            }
        }
    }
    

    function okNewProfileJButtonActionPerformed_1(evt) {
        try {
            local newProfileName = this.newProfileNameJTextField.getText_0();
            this.getGenericProfiles_0().add_1(newProfileName);
            this.genericProfilesJList.setModel_1(this.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0());
            this.genericProfilesJList.setSelectedValue_2(newProfileName, true);
            this.newProfileJDialog.setVisible_1(false);
            this.updateProfileUI_1(newProfileName);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "okNewProfileJButtonActionPerformed", e);
            } else {
                throw jcaught6;
            }
        }
    }
    

    function newProfileJButtonActionPerformed_1(evt) {
        this.newProfileJDialog.setVisible_1(true);
    }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okNewProfileJButtonActionPerformed_1(evt);
        }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ListSelectionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function valueChanged_1(evt) {
            this.jouter.genericProfilesJListValueChanged_1(evt);
        }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.newProfileJButtonActionPerformed_1(evt);
        }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.deleteProfileJButtonActionPerformed_1(evt);
        }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.screenCaptureJRadioButtonActionPerformed_1(evt);
        }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.savedCaptureJRadioButtonActionPerformed_1(evt);
        }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.captureMotionAnalysisJCheckBoxActionPerformed_1(evt);
        }
}

::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 <- class(::JObject) {
    static jclassname = "GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8() {
            ;
    }
        

        function jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.captureComparisonJCheckBoxActionPerformed_1(evt);
        }
}


