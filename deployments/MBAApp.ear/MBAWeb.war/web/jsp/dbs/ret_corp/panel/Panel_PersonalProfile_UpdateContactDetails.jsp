<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_PersonalProfile_UpdateContactDetails" pagetype="new"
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
<Select id="PRF_PHN" name="PRF_PHN"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject6}" var="variable1" varStatus="position">
		<%--<Option value="<mba:out value="${variable1.code}"  />"> <mba:out value="${variable1.description}" />
		</Option>--%>
		<Option value="<mba:out value="${variable1.code}"  />"
			<mba:if test="${variable1.code eq preferredPhone}">selected="1"</mba:if>>
			<mba:out value="${variable1.description}" />
		</Option>
	</mba:forEach></Select></Panel></Panel>	
	
<Panel id="pnl_currency" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="pnllbl_currency" styleclass="clsFMBElementStyle1">
<Label id="lbl_currency" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.ChangeContactDetails.PreferredEMail" /></Label></Panel>
<Panel id="pnlTXN_CRN" styleclass="clsFMBElementStyle2">
<Select id="PRF_EMAIL" name="PRF_EMAIL"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject5}" var="variable" varStatus="position">
	
	<Option value="<mba:out value="${variable.code}"  />"
			<mba:if test="${variable.code eq preferredEMail}">selected="0"</mba:if>>
			<mba:out value="${variable.description}" />
		</Option>
	
	
		<%--<Option value="<mba:out value="${variable.code}"  />"> <mba:out value="${variable.description}" />
		</Option>--%>
	</mba:forEach></Select></Panel></Panel>	
	
		
<Panel id="pnllbl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.HomePhoneNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Input id="HOME_PH_NUMBERCOUNTRY" name="HOME_PH_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${homePhoneNumberCountry}"></Input>
							<Input id="HOME_PH_NUMBERCITY" name="HOME_PH_NUMBERCITY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${homePhoneNumberCity}"></Input>
							<Input id="HOME_PH_NUMBERLOCALCODE" name="HOME_PH_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${homePhoneNumberLocalCode}"></Input>
						</Panel>
						
</Panel>


<Panel id="pnllbl_UserID" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.WorkPhoneNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Input id="WORK_PH_NUMBERCOUNTRY" name="WORK_PH_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${workPhoneNumberCountry}"></Input>
							<Input id="WORK_PH_NUMBERCITY" name="WORK_PH_NUMBERCITY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${workPhoneNumberCity}"></Input>
							<Input id="WORK_PH_NUMBERLOCALCODE" name="WORK_PH_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${workPhoneNumberLocalCode}"></Input>
						</Panel>
						
</Panel>

<Panel id="pnllbl_UserID1" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.CommNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Input id="COMMN_PH_NUMBERCOUNTRY" name="COMMN_PH_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${commPhoneNumberCountry}"></Input>
							<Input id="COMMN_PH_NUMBERCITY" name="COMMN_PH_NUMBERCITY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${commPhoneNumberCity}"></Input>
							<Input id="COMMN_PH_NUMBERLOCALCODE" name="COMMN_PH_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${commPhoneNumberLocalCode}"></Input>
						</Panel>
						
</Panel>


<Panel id="pnllbl_UserID2" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.MobileNUmber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Input id="MOBILE_NUMBERCOUNTRY" name="MOBILE_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${mobileNumberCountry}"></Input>
							<Input id="MOBILE_NUMBERCITY" name="MOBILE_NUMBERCITY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${mobileNumberCity}"></Input>
							<Input id="MOBILE_NUMBERLOCALCODE" name="MOBILE_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${mobileNumberLocalCode}"></Input>
						</Panel>
						
</Panel>

<Panel id="pnllbl_UserID3" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.FaxNumber"/>
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New" layout="horizontal">
				    		<!--  mobile number max length in each txtbx 3 3 4 -->
							<Input id="FAX_NUMBERCOUNTRY" name="FAX_NUMBERCOUNTRY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${faxNumberCountry}"></Input>
							<Input id="FAX_NUMBERCITY" name="FAX_NUMBERCITY" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${faxNumberCountry}"></Input>
							<Input id="FAX_NUMBERLOCALCODE" name="FAX_NUMBERLOCALCODE" styleclass="New_Phone_textbox_86dp" type="number" maxlength="5" size="5" value="${faxNumberLocalCode}"></Input>
						</Panel>
						
</Panel>

<Panel id="pnl_UserID4" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.PersonalEMailId" />
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New">
							<Input id="PERSONAL_EMAILID" name="PERSONAL_EMAILID" type="text" styleclass="RightInput_Text_280dp" value="${personalEmailID}" />
				    	</Panel>
</Panel>

<Panel id="pnl_UserID5" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.WorkEMailId" />
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New">
							<Input id="WORK_EMAILID" name="WORK_EMAILID" type="text" styleclass="RightInput_Text_280dp" value="${workEmailID}"/>
				    	</Panel>
</Panel>
	
<Panel id="pnl_UserID6" styleclass="Transfers_Panel_Components">
						<Label id="lbl_UserID" styleclass="TextBox_LBL_accDetleft48dp">
							<mba:message key="Panel.Label.ChangeContactDetails.WorkExtenNumber" />
						</Label>
		    			<Panel id="pnlval_UserID" styleclass="DoubleInput_Panel_Zone4_New">
							<Input id="WORK_EXTN_NUMBER" name="WORK_EXTN_NUMBER" type="text" styleclass="RightInput_Text_280dp" value="${workExtensionNumber}"/>
				    	</Panel>
</Panel>


<Panel id="pnl_buttons" styleclass="clsFMBButtonSmallPanel">
<Button id="ContactChangeRq" name="ContactChangeRq"
	styleclass="clsFMBSingleButton" type="submit">
	<mba:message key="Panel.Label.ChangeContactDetails.Continue" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>