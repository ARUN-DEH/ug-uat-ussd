<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_PersonalProfile_UpdateContactDetails_Contd" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>

<Panel id="Moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="moduleheaderlabel" styleclass="clsFMBModuleLabel"><mba:message key="Panel.Label.ChangeContactDetails" /></Label>
</Panel>
<Panel id="module_fav_panel" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="bodyPanel" styleclass="clsFMBBodyPanel">
	
<Panel id="pnl_currency" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="pnllbl_currency" styleclass="clsFMBElementStyle1">
<Label id="lbl_currency" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.ChangeContactDetails.PreferredPhone" /></Label></Panel>
<Panel id="pnlTXN_CRN" styleclass="clsFMBElementStyle2">
	<Label id="lbl_custID" styleclass="clsFMBLabelMedium"> ${PRF_PHN}  </Label></Panel></Panel>	
	
<Panel id="pnl_currency" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="pnllbl_currency" styleclass="clsFMBElementStyle1">
<Label id="lbl_currency" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.ChangeContactDetails.PreferredEMail" /></Label></Panel>
<Panel id="pnlTXN_CRN" styleclass="clsFMBElementStyle2">
	<Label id="lbl_custID" styleclass="clsFMBLabelMedium"> ${PRF_EMAIL}  </Label></Panel></Panel>	
	
		
<Panel id="pnllbl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.HomePhoneNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Label id="HOME_PH_NUMBERCOUNTRY" name="HOME_PH_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp">${HOME_PH_NUMBERCOUNTRY}</Label>
							<Label id="HOME_PH_NUMBERCITY" name="HOME_PH_NUMBERCITY" styleclass="New_Phone_textbox_86dp">${HOME_PH_NUMBERCITY}</Label>
							<Label id="HOME_PH_NUMBERLOCALCODE" name="HOME_PH_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp">${HOME_PH_NUMBERLOCALCODE}</Label>
						</Panel>
						
</Panel>


<Panel id="pnllbl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.WorkPhoneNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Label id="WORK_PH_NUMBERCOUNTRY" name="WORK_PH_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" >${WORK_PH_NUMBERCOUNTRY}</Label>
							<Label id="WORK_PH_NUMBERCITY" name="WORK_PH_NUMBERCITY" styleclass="New_Phone_textbox_86dp" >${WORK_PH_NUMBERCITY}</Label>
							<Label id="WORK_PH_NUMBERLOCALCODE" name="WORK_PH_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp">${WORK_PH_NUMBERLOCALCODE}</Label>
						</Panel>
						
</Panel>

<Panel id="pnllbl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.CommNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Label id="COMMN_PH_NUMBERCOUNTRY" name="COMMN_PH_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" >${COMMN_PH_NUMBERCOUNTRY}</Label>
							<Label id="COMMN_PH_NUMBERCITY" name="COMMN_PH_NUMBERCITY" styleclass="New_Phone_textbox_86dp" >${COMMN_PH_NUMBERCITY}</Label>
							<Label id="COMMN_PH_NUMBERLOCALCODE" name="COMMN_PH_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" >${COMMN_PH_NUMBERLOCALCODE}</Label>
						</Panel>
						
</Panel>


<Panel id="pnllbl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.MobileNUmber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Label id="MOBILE_NUMBERCOUNTRY" name="MOBILE_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" type="number" >${MOBILE_NUMBERCOUNTRY}</Label>
							<Label id="MOBILE_NUMBERCITY" name="MOBILE_NUMBERCITY" styleclass="New_Phone_textbox_86dp" type="number" >${MOBILE_NUMBERCITY}</Label>
							<Label id="MOBILE_NUMBERLOCALCODE" name="MOBILE_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" >${MOBILE_NUMBERLOCALCODE}</Label>
						</Panel>
						
</Panel>

<Panel id="pnllbl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.FaxNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Label id="FAX_NUMBERCOUNTRY" name="FAX_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" >${FAX_NUMBERCOUNTRY}</Label>
							<Label id="FAX_NUMBERCITY" name="FAX_NUMBERCITY" styleclass="New_Phone_textbox_86dp" >${FAX_NUMBERCITY}</Label>
							<Label id="FAX_NUMBERLOCALCODE" name="FAX_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" >${FAX_NUMBERLOCALCODE}</Label>
						</Panel>
						
</Panel>

<Panel id="pnl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.PersonalEMailId" />
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New">
							<Label id="PERSONAL_EMAILID" name="PERSONAL_EMAILID" type="text" styleclass="RightInput_Text_280dp">${PERSONAL_EMAILID}</Label>
				    	</Panel>
</Panel>

<Panel id="pnl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.WorkEMailId" />
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New">
							<Label id="WORK_EMAILID" name="WORK_EMAILID" type="text" styleclass="RightInput_Text_280dp" >${WORK_EMAILID}</Label>
				    	</Panel>
</Panel>
	
<Panel id="pnl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.WorkExtenNumber" />
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New">
							<Label id="WORK_EXTN_NUMBER" name="WORK_EXTN_NUMBER" type="text" styleclass="RightInput_Text_280dp" >${WORK_EXTN_NUMBER}</Label>
				    	</Panel>
</Panel>
<Panel id="module_auth_panel" styleclass="clsFMBAuthPanel">
<mba:authorization /></Panel>

<Panel id="pnl_buttons" styleclass="clsFMBButtonSmallPanel">
<Button id="SubmitContactChange" name="SubmitContactChange"
	styleclass="clsFMBSingleButton" type="submit">
	<mba:message key="Panel.Label.ChangeContactDetails.Submit" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>