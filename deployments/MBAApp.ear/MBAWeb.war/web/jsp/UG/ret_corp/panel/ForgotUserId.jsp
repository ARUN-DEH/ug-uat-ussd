<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="ForgotUserId" styleclass="clsFMBViewcontainer" pagetype="New" >
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle" >
 
	  <Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
		file="Panel_Header.jsp"%>
	  </Panel>
	  <Panel id="moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel" >		  
	 
		 <Panel id="moduleLabelPanel" styleclass="clsFMBModulecontentpnl">
			<Label id="module_label" styleclass="clsFMBModuleLabel">
				<mba:message key="ForgotUserid.Label.module" />
			 </Label>					        
		 </Panel>
				       
		<Panel id="module_fav_panel" styleclass="clsFMBFavPanel">
			<mba:favorite />
		</Panel>
		<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
			<mba:Help />
		</Panel>
	</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel" >
    <Panel id="AccNo_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_AccNo" styleclass="clsFMBElementStyle1">
			<Label id="accno_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.act_no" /></Label>
	  </Panel>
	  <Panel id="pnl_AccNo" styleclass="clsFMBElementStyle2">
		<Input id="AccountId" maxlength="25" name="AccountId" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
     <Panel id="CardNo_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_CardNo" styleclass="clsFMBElementStyle1">
			<Label id="cardno_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.cardno" /></Label>
	  </Panel>
	  <Panel id="pnl_cardno" styleclass="clsFMBElementStyle2">
		<Input id="CardNo" maxlength="25" name="CardNo" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
	
	 <Panel id="FirstName_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_FirstName" styleclass="clsFMBElementStyle1">
			<Label id="firstname_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.firstname" /></Label>
	  </Panel>
	  <Panel id="pnl_firstname" styleclass="clsFMBElementStyle2">
		<Input id="FirstName" maxlength="25" name="FirstName" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
	 <Panel id="LastName_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_LastName" styleclass="clsFMBElementStyle1">
			<Label id="lastname_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.lastname" /></Label>
	  </Panel>
	  <Panel id="pnl_lastname" styleclass="clsFMBElementStyle2">
		<Input id="LastName" maxlength="25" name="LastName" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
	
	 <Panel id="DateOfBirth_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_DOB" styleclass="clsFMBElementStyle1">
			<Label id="dob_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.dateofbirth" /></Label>
	  </Panel>
	  <Panel id="pnl_dob" styleclass="clsFMBElementStyle2">
		<Date format="${MBPanel_DateFormat}" id="DateOfBirth" name="DateOfBirth" styleclass="clsFMBDatePicker">
			${fn:parseCurrentDateWithFormat(cm, MBPanel_DateFormat)}
		</Date>
	  </Panel>
	</Panel>
	
	 <Panel id="MaidenName_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_MaidenName" styleclass="clsFMBElementStyle1">
			<Label id="maidenname_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.mothermaidenname" /></Label>
	  </Panel>
	  <Panel id="pnl_maidenname" styleclass="clsFMBElementStyle2">
		<Input id="MothersMaidenName" maxlength="25" name="MothersMaidenName" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
    
    <Panel id="EmailId_Panel" styleclass="clsFMBRowStyle" >
        <Panel id="pnllbl_EmailId" styleclass="clsFMBElementStyle1" >
         	<Label id="emaild_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.email" /></Label>
       	</Panel>
        <Panel id="pnl_emailid" styleclass="clsFMBElementStyle2" >
        	<Input id="EmailId" styleclass="clsFMBTextbox"  type="text"   name="EmailId" placeholder="john@gmail.com"></Input>
       	</Panel>
    </Panel>
     	 
    <Panel id="MobNo_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_MobNo" styleclass="clsFMBElementStyle1">
			<Label id="mobno_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.mobileno" /></Label>
	  </Panel>
	  <Panel id="pnl_mobno" styleclass="clsFMBElementStyle2">
		<Input id="MobileNumber" maxlength="25" name="MobileNumber" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
	
	 <Panel id="CommAddr_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_CommAddr" styleclass="clsFMBElementStyle1">
			<Label id="commadd_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.commaddr" /></Label>
	  </Panel>
	  <Panel id="pnl_commaddr" styleclass="clsFMBElementStyle2">
		<Input id="CommunicationAddress" maxlength="25" name="CommunicationAddress" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
	
	 <Panel id="City_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_City" styleclass="clsFMBElementStyle1">
			<Label id="city_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.city" /></Label>
	  </Panel>
	  <Panel id="pnl_city" styleclass="clsFMBElementStyle2">
		<Input id="City" maxlength="25" name="City" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
	
	 <Panel id="State_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_State" styleclass="clsFMBElementStyle1">
			<Label id="state_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.state" /></Label>
	  </Panel>
	  <Panel id="pnl_state" styleclass="clsFMBElementStyle2">
		<Input id="State" maxlength="25" name="State" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
       <Panel id="Country_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_Country" styleclass="clsFMBElementStyle1">
			<Label id="country_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.country" /></Label>
	  </Panel>
	  <Panel id="pnl_country" styleclass="clsFMBElementStyle2">
		<Input id="Country" maxlength="25" name="Country" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
	
	 <Panel id="PostalCode_panel" styleclass="clsFMBRowStyle" >
      <Panel id="pnllbl_postcode" styleclass="clsFMBElementStyle1">
			<Label id="postcode_label" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.postalcode" /></Label>
	  </Panel>
	  <Panel id="pnl_postcode" styleclass="clsFMBElementStyle2">
		<Input id="PostalCode" maxlength="25" name="PostalCode" styleclass="clsFMBTextbox" type="text"></Input>
	  </Panel>
	</Panel>
 <Panel id="button_panel" styleclass="clsFMBButtonPanel"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
  <Button id="CancelRq" name="CancelRq" styleclass="clsFMBButtonCancel"
	type="button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
       <Button id="__AUTHENTICATE__" name="__AUTHENTICATE__"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="ForgotUserid.continue" />
</Button>
		</Panel></Panel>
    <Panel id="hidden_inputs" styleclass="abc" showscrollbar="both">
      <Input id="USER_TYPE" styleclass="abc" value="1" type="text" name="USER_TYPE" hidden="1"></Input>
      <Input id="MBLocale" styleclass="abc" name="MBLocale" value="en" type="text" hidden="1"></Input>
      <Input id="AUTHENTICATION_REQUEST" styleclass="abc" name="AUTHENTICATION_REQUEST" value="True" type="text" hidden="1"></Input>
      <Input id="__AUTHENTICATE_" styleclass="abc" name="__AUTHENTICATE__" value="1" type="text" hidden="1"></Input>
      <Input id="Language" styleclass="abc" name="Language" value="en" type="text" hidden="1"></Input>
    </Panel>
   
  </Panel>
  <SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>
