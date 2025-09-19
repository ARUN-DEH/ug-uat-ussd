<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AirtimeAcc2MobVoucherTopUp_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="ATMVoucherCnfmPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		<Label id="ATMVoucherCnfmLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Airtime.Acc2MobVoucher"/>
		</Label>

		<Panel id="ATMVoucherCnfmPanel2" sepspacing="2" styleclass="TransactionPanelStyle123">
			
			<Panel id="ATMVoucherCnfmPanel3"  styleclass="TransactionPanelStyle_Airtime12">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false"/>
			</Panel>
			
			<%@ include file="AB_Error.jsp" %>
			
			<Panel halign="center" id="ATMVoucherCnfmPanel4" layout="vertical" top="25%"  sepspacing="0" styleclass="form_details_Vou">
	
				<Panel height="6%" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="ATMVoucherCnfmLabel2" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
               		<Label id="ATMVoucherCnfmLabel3" styleclass="Label_Components" left="55%">
						<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label>
				</Panel>
			
			    <Panel height="6%" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="ATMVoucherCnfmLabel4" styleclass="Label_Components">
						<fmt:message key="Airtime.MNO"/>
                	</Label>
               		<Label id="ATMVoucherCnfmLabel5" styleclass="Label_Components" left="55%">
						<mbaParams:value key="MNO"/>
                	</Label>
				</Panel>
			
				<Panel height="6%" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="ATMVoucherCnfmLabel6" styleclass="Label_Components">
						<fmt:message key="Airtime.MobileNo"/>
                	</Label>
               		<Label id="ATMVoucherCnfmLabel7" styleclass="Label_Components_one">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Label id="ATMVoucherCnfmLabel11" styleclass="Label_Components_Two">
						<mbaParams:value key="BeneficiaryMobileNo"/>
                	</Label> 
				</Panel>
			
				<Panel  height="6%" layout="horizontal" sepspacing="10">
		        	<Label id="ATMVoucherCnfmLabel8" styleclass="Label_Components">
				    	<fmt:message key="Airtime.AirtimeValue"/>
			    	</Label>
			    	
			    	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	
			     	<Label id="ATMVoucherCnfmLabel9" styleclass="Label_Components_Two">
						<mbaParams:value key="Amount"/>
                	</Label>
				</Panel>
				
			
	        	<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="ATMVoucherCnfmLabel11" styleclass="Label_Components">
						<fmt:message key="Cust.Auth.OTP"/>
                	</Label>
                
                	<Input id="OTP" styleclass="Input_Style" left="55%" maxlength="5" type="password" width="25%"/>
				</Panel>
			</Panel>
			
			<Panel halign="center" sepspacing="10" top="60%" height="24%" left="20%" layout="Horizontal">
				<%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
			
           	<Panel layout="horizontal" id="ATMVoucherCnfmPanel5" left="30%" top="85%" sepspacing="12">
				<Button value="Back" id="BackButton" styleclass="Button_All" type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue" id="ContinueButton" styleclass="Button_All" type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel" id="CancelButton" styleclass="Button_Cancel" type="submit">
      			<fmt:message key="Button.Cancel"/>
      			</Button>         
			</Panel>
             
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>
