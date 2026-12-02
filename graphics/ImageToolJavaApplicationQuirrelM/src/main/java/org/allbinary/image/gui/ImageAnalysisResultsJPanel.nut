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
// package org.allbinary.image.gui

::ImageAnalysisResultsJPanel <- class(::JPanel) {
    static jclassname = "ImageAnalysisResultsJPanel";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    avgBlueJTextField = null;
    avgGreenJTextField = null;
    avgRedJTextField = null;
    jComboBox1 = null;
    jLabel1 = null;
    jLabel10 = null;
    jLabel11 = null;
    jLabel12 = null;
    jLabel13 = null;
    jLabel2 = null;
    jLabel3 = null;
    jLabel4 = null;
    jLabel5 = null;
    jLabel6 = null;
    jLabel7 = null;
    jLabel8 = null;
    jLabel9 = null;
    matchingPixelsJTextField = null;
    maxBlueJTextField = null;
    maxGreenJTextField = null;
    maxRedJTextField = null;
    minBlueJTextField = null;
    minGreenJTextField = null;
    minRedJTextField = null;
    percentMatchingJTextField = null;
    totalPixelsJTextField = null;

    function initFields_ImageAnalysisResultsJPanel() {
        this.avgBlueJTextField = null;
        this.avgGreenJTextField = null;
        this.avgRedJTextField = null;
        this.jComboBox1 = null;
        this.jLabel1 = null;
        this.jLabel10 = null;
        this.jLabel11 = null;
        this.jLabel12 = null;
        this.jLabel13 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jLabel4 = null;
        this.jLabel5 = null;
        this.jLabel6 = null;
        this.jLabel7 = null;
        this.jLabel8 = null;
        this.jLabel9 = null;
        this.matchingPixelsJTextField = null;
        this.maxBlueJTextField = null;
        this.maxGreenJTextField = null;
        this.maxRedJTextField = null;
        this.minBlueJTextField = null;
        this.minGreenJTextField = null;
        this.minRedJTextField = null;
        this.percentMatchingJTextField = null;
        this.totalPixelsJTextField = null;
    }
    

    function jinit_ImageAnalysisResultsJPanel_1(imageAnalysisResultsArray) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ImageAnalysisResultsJPanel();
        this.initComponents_0();
        local imageAnalysisResults = imageAnalysisResultsArray[0];
        this.updateImageColorRangeResults_1(imageAnalysisResults);
        return this;
    }
    

    function initComponents_0() {
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.jLabel3 = ::JLabel().jinit_JLabel_0();
        this.percentMatchingJTextField = ::JTextField().jinit_JTextField_0();
        this.totalPixelsJTextField = ::JTextField().jinit_JTextField_0();
        this.matchingPixelsJTextField = ::JTextField().jinit_JTextField_0();
        this.jComboBox1 = ::JComboBox().jinit_JComboBox_0();
        this.jLabel4 = ::JLabel().jinit_JLabel_0();
        this.jLabel5 = ::JLabel().jinit_JLabel_0();
        this.jLabel6 = ::JLabel().jinit_JLabel_0();
        this.jLabel7 = ::JLabel().jinit_JLabel_0();
        this.avgRedJTextField = ::JTextField().jinit_JTextField_0();
        this.avgGreenJTextField = ::JTextField().jinit_JTextField_0();
        this.avgBlueJTextField = ::JTextField().jinit_JTextField_0();
        this.minGreenJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel8 = ::JLabel().jinit_JLabel_0();
        this.jLabel9 = ::JLabel().jinit_JLabel_0();
        this.jLabel10 = ::JLabel().jinit_JLabel_0();
        this.minRedJTextField = ::JTextField().jinit_JTextField_0();
        this.minBlueJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel11 = ::JLabel().jinit_JLabel_0();
        this.jLabel12 = ::JLabel().jinit_JLabel_0();
        this.jLabel13 = ::JLabel().jinit_JLabel_0();
        this.maxRedJTextField = ::JTextField().jinit_JTextField_0();
        this.maxGreenJTextField = ::JTextField().jinit_JTextField_0();
        this.maxBlueJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel1.setText_1("Matching Pixels:");
        this.jLabel2.setText_1("Total Pixels:");
        this.jLabel3.setText_1("Percent Matching:");
        this.percentMatchingJTextField.setEditable_1(false);
        this.totalPixelsJTextField.setEditable_1(false);
        this.matchingPixelsJTextField.setEditable_1(false);
        this.jComboBox1.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1([::CommonPhoneStrings.getInstance_0().ONE]));
        this.jComboBox1.setEnabled_1(false);
        this.jLabel4.setText_1("Image:");
        this.jLabel5.setText_1("Average Red:");
        this.jLabel6.setText_1("Average Green:");
        this.jLabel7.setText_1("Average Blue:");
        this.avgRedJTextField.setEditable_1(false);
        this.avgGreenJTextField.setEditable_1(false);
        this.avgBlueJTextField.setEditable_1(false);
        this.minGreenJTextField.setEditable_1(false);
        this.jLabel8.setText_1("Min Red:");
        this.jLabel9.setText_1("Min Green:");
        this.jLabel10.setText_1("Min Blue:");
        this.minRedJTextField.setEditable_1(false);
        this.minBlueJTextField.setEditable_1(false);
        this.jLabel11.setText_1("Max Red:");
        this.jLabel12.setText_1("Max Green:");
        this.jLabel13.setText_1("Max Blue:");
        this.maxRedJTextField.setEditable_1(false);
        this.maxGreenJTextField.setEditable_1(false);
        this.maxBlueJTextField.setEditable_1(false);
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.jLabel3).addComponent_1(this.jLabel2).addComponent_1(this.jLabel1).addComponent_1(this.jLabel5).addComponent_1(this.jLabel6).addComponent_1(this.jLabel7).addComponent_1(this.jLabel4)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.jComboBox1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 81, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.avgBlueJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 81, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.avgGreenJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 81, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.avgRedJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 81, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.totalPixelsJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 81, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.percentMatchingJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 81, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.matchingPixelsJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 81, ::Short.staticGet_MAX_VALUE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.jLabel12).addComponent_1(this.jLabel13).addComponent_1(this.jLabel8).addComponent_1(this.jLabel9).addComponent_1(this.jLabel10).addComponent_1(this.jLabel11)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.minRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 82, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.maxGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 82, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.minGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 82, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.minBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 82, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.maxRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 82, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.maxBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 82, ::GroupLayout.staticGet_PREFERRED_SIZE())).addContainerGap_2(18, ::Short.staticGet_MAX_VALUE())));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel4).addComponent_4(this.jComboBox1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_4(this.matchingPixelsJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel8).addComponent_4(this.minRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel2).addComponent_4(this.totalPixelsJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel9).addComponent_4(this.minGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel3).addComponent_4(this.percentMatchingJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel10).addComponent_4(this.minBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel5).addComponent_4(this.avgRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel11).addComponent_4(this.maxRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel6).addComponent_4(this.avgGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.maxGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel12)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel7).addComponent_4(this.avgBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel13).addComponent_4(this.maxBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()))));
    }
    

    function updateImageColorRangeResults_1(imageAnalysisResults) {
        local imageColorRangeResults = imageAnalysisResults.getImageColorRangeResults_0();
        this.matchingPixelsJTextField.setText_1(::jcall(imageColorRangeResults.getMatchingPixelsChecked_0(), "toString_0"));
        this.totalPixelsJTextField.setText_1(::jcall(imageColorRangeResults.getTotalPixelsChecked_0(), "toString_0"));
        this.percentMatchingJTextField.setText_1(::jcall(::jtofloat(imageColorRangeResults.getPercent_0()), "toString_0"));
        local imageColorResults = imageAnalysisResults.getImageColorResults_0();
        this.avgRedJTextField.setText_1(::jcall(::jtofloat(imageColorResults.getColorAverage_0().getAvgRed_0()), "toString_0"));
        this.avgGreenJTextField.setText_1(::jcall(::jtofloat(imageColorResults.getColorAverage_0().getAvgGreen_0()), "toString_0"));
        this.avgBlueJTextField.setText_1(::jcall(::jtofloat(imageColorResults.getColorAverage_0().getAvgBlue_0()), "toString_0"));
        this.minRedJTextField.setText_1(::jcall(imageColorResults.getColorRange_0().getMinRed_0(), "toString_0"));
        this.minGreenJTextField.setText_1(::jcall(imageColorResults.getColorRange_0().getMinGreen_0(), "toString_0"));
        this.minBlueJTextField.setText_1(::jcall(imageColorResults.getColorRange_0().getMinBlue_0(), "toString_0"));
        this.maxRedJTextField.setText_1(::jcall(imageColorResults.getColorRange_0().getMaxRed_0(), "toString_0"));
        this.maxGreenJTextField.setText_1(::jcall(imageColorResults.getColorRange_0().getMaxGreen_0(), "toString_0"));
        this.maxBlueJTextField.setText_1(::jcall(imageColorResults.getColorRange_0().getMaxBlue_0(), "toString_0"));
    }
}


