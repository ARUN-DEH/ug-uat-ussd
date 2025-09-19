<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_CashDeposit_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

    <mba:set var="title"><fmt:message key="HomePage.Cash.Deposit"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>
		
	<Panel id="CDConfirmationPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
	
	    <Label styleclass="HeaderLabel"  id="CDConfirmationLabel1" sepspacing="0">
	        <fmt:message key="HomePage.Cash.Deposit"/>
	    </Label>
	
	    <Panel id="CDConfirmationPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		    <Panel  halign="left" id="CDConfirmationPanel3"  styleclass="TransactionPanelStyle_CD">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%> 
        	 
        	 <Panel halign="center" id="CDConfirmationPanel4" layout="horizontal" top="25%" sepspacing="0" styleclass="form_detailsCD">       	
      
			     <Panel  height="170" vscrollable="true" showscrollbar="true" sepspacing="10" id="CDConfirmationPanel5" layout="vertical" width="50%">
			         
			        <Panel layout="horizontal" height="30" >
			            <Label  id="CDTransactionLabel2" styleclass="Label_HeaderComponents" valign="middle" halign="left">
				            <fmt:message key="CashDepositTxn.BeneficiaryDetails"/>
			            </Label>
			        </Panel>
			 
			         <Panel layout="horizontal" sepspacing="10" height="30" styleclass="Migration_Scroll">
		                 <Label id="CDConfirmationLabel3"  styleclass="Label_Components_Bluecash" >
				             <fmt:message key="CashDepositTxn.BeneficiaryAccountNumber"/>
			             </Label>
			             <Label  id="CDConfirmationLabel4" styleclass="Label_Components"  >
				             <mbaParams:value key="UniqueIdentifier"/>
			             </Label>
			         </Panel>
			
			         <Panel layout="horizontal"  height="30" styleclass="Migration_Scroll">
		                 <Label  id="CDConfirmationLabel5"  styleclass="Label_Components_Bluecash">
				             <fmt:message key="CashDepositTxn.BeneficiaryReference"/>
			             </Label>
			             <Label  id="CDConfirmationLabel6" styleclass="Label_Components" >
				             <mbaParams:value key="BeneficiaryReference"/>
			             </Label>
			         </Panel>
			
			         <Panel layout="horizontal" sepspacing="10" height="30">
		                 <Label  id="CDConfirmationLabel7" styleclass="Label_Components_Bluecash">
				             <fmt:message key="CashDepositTxn.BeneficiaryMobileNo"/>
			             </Label>
			             <Label  id="CDConfirmationLabel8" styleclass="Label_Components">
				             <mbaParams:value key="BeneficiaryMobileNo"/>
			             </Label>
			         </Panel>
			
			         <Panel layout="horizontal" sepspacing="10" height="30">
		                 <Label  id="CDConfirmationLabel9"  styleclass="Label_Components_Bluecash">
				             <fmt:message key="CashDepositTxn.Amount"/>
			             </Label>
			    
			             <Label id="CDConfirmationLabel10"   styleclass="Label_Components_One" >
				             <mba:out value="${sessionScope.loginVO.currencyCode}"/>
			             </Label>
			    
			             <Label  styleclass="Label_Components_Two" id="CDConfirmationLabel11"   >
				             <mbaParams:value key="Amount"/>
			             </Label>
			         </Panel>
			     </Panel>
			     <Panel  height="250" sepspacing="10" id="CDConfirmationPanel6" layout="vertical"  width="50%">
			         
			         <Panel height="30" layout="horizontal" >
			             <Label  styleclass="Label_HeaderComponents" id="CDConfirmationLabe12" >
				             <fmt:message key="CashDepositTxn.DepositorDetails"/>
			             </Label>
			         </Panel>
			 
			         <Panel layout="horizontal"  height="30" styleclass="Migration_Scroll">
		                 <Label id="CDConfirmationLabel13"  styleclass="Label_Components_CR" >
				             <fmt:message key="CashDepositTxn.DepositorName"/>
			             </Label>
			             <Label id="CDConfirmationLabel14" styleclass="Label_Components" >
				             <mbaParams:value key="DepositorName"/>
			             </Label>
			         </Panel>
			
			         <Panel layout="horizontal" sepspacing="10" height="30">
		                 <Label id="CDConfirmationLabel15" styleclass="Label_Components_CR">
				             <fmt:message key="CashDepositTxn.DepositorMobileNo"/>
			             </Label>
			             <Label  id="CDConfirmationLabel16" styleclass="Label_Components" >
				             <mbaParams:value key="DepositorMobileNo"/>
			             </Label>
			         </Panel>
			     </Panel>
			 </Panel>
			 
			 <Panel halign="center" sepspacing="15" top="60%" layout="horizontal" height="25%">
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			 </Panel>
			 
			 <Panel layout="horizontal" id="Button_Panel" left="30%" top="85%" sepspacing="12">
				<Button value="Back" styleclass="Button_All" id="HeaderLabel112" type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue" id="HeaderLabel112" styleclass="Button_All" type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel" id="HeaderLabel112" styleclass="Button_Cancel" type="submit">
      			<fmt:message key="Button.Cancel"/>
      			</Button>         
			</Panel>
         </Panel>
     </Panel>
 	 <mbaParams:mbparam/>
     <mbaParams:sessionKey/>		
</Viewcontainer>
