<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_CashDeposit_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >

    <mba:set var="title"><fmt:message key="HomePage.Cash.Deposit"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
        <jsp:param name="title" value="${title}"/>
	</jsp:include>
	
    <Panel id="CDTransactionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
	    
	    <Label  styleclass="HeaderLabel" id="CDTransactionLabel1" sepspacing="0">
	        <fmt:message key="HomePage.Cash.Deposit"/>
	    </Label>
		
		<Panel id="CDTransactionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		    
		    <Panel id="CDTransactionPanel3" sepspacing="0" styleclass="TransactionPanelStyle_CD">
			  	<Image  styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/> 
        	</Panel> 
        	
        	<%@ include file="AB_Error.jsp"%> 	
        	
        	<Panel halign="center" id="CDTransactionPanel4" layout="horizontal"   sepspacing="0" styleclass="Migration_CD2"  >       	
                 
                <Panel   vscrollable="true" showscrollbar="true"  id="CDTransactionPanel5" sepspacing="10" layout="vertical"  styleclass="Migration_CD3">
			         
			        <Panel layout="horizontal" styleclass="Migration_CR11"   >
			            <Label  id="CDTransactionLabel2"  styleclass="Label_HeaderComponents" >
				            <fmt:message key="CashDepositTxn.BeneficiaryDetails"/>
			            </Label>
			        </Panel>
			
			        <Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR11">
		                <Label  id="CDTransactionLabel3"  styleclass="Label_Components" >
				            <fmt:message key="CashDepositTxn.BeneficiaryAccountNumber"/>
			            </Label>
			            
			            
			            <Input id="UniqueIdentifier" value="<mbaParams:value key="BeneficiaryAccountNumber"/>"  styleclass="Migration_CD4"  maxlength="16"   type="text"   />  
			             <Input type="text" id="UniqueIdentifierType" value="ACNO" hidden="1"/>
			        </Panel>
			
			        <Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR11">
		                <Label  id="CDTransactionLabel4" styleclass="Label_Components" >
				        <fmt:message key="CashDepositTxn.BeneficiaryReference"/>
			            </Label>
			            <Input id="BeneficiaryReference" autofocus="0" value=" <mbaParams:value key="BeneficiaryReference"/>" styleclass="Migration_CD4" maxlength="50" type="text"  />  
			        </Panel>
			
			        <Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR11">
		                <Label  id="CDTransactionLabel5" styleclass="Label_Components" >
				            <fmt:message key="CashDepositTxn.BeneficiaryMobileNo"/>
			            </Label>
			            
			            <Label  id="CDTransactionLabel7" styleclass="Label_Components_one"   >
				            <mba:out value="${COUNTRY_CODE}"/>
			            </Label>
			            <Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>"   maxlength="8" styleclass="Migration_CD5" type="number"  />  
			           
			        </Panel>
			
			        <Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR11">
		                <Label  id="CDTransactionLabel6" styleclass="Label_Components" >
				        <fmt:message key="CashDepositTxn.Amount"/>
			            </Label>
			            <Label  id="CDTransactionLabel7" styleclass="Label_Components_one">
				            <mba:out value="${sessionScope.loginVO.currencyCode}"/>
			            </Label>
			            <Input id="Amount" styleclass="Migration_CD5"  value="<mbaParams:value key="Amount"/>"  maxlength="17"  type="number" />  
						
						<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
									        
			        </Panel>
			        
			    </Panel>
			    <Panel  styleclass="Migration_CD3"  layout="vertical"  id="CDTransactionPanel6" >
			        <Panel layout="horizontal" styleclass="Migration_CR11" >
			            <Label  valign="middle" halign="left" styleclass="Label_HeaderComponents"  id="CDTransactionLabel8"  >
				            <fmt:message key="CashDepositTxn.DepositorDetails"/>
			            </Label>
			       </Panel>
			 
			        <Panel layout="horizontal"  styleclass="Migration_CR11">
		                <Label id="CDTransactionLabel9" styleclass="Label_Components" >
				            <fmt:message key="CashDepositTxn.DepositorName"/>
			            </Label>
			            <Input id="DepositorName" value="<mbaParams:value key="DepositorName"/>" styleclass="Migration_CD4" maxlength="160" type="text" />  
			        </Panel>
			
			        <Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR11">
		                <Label  id="CDTransactionLabel10" styleclass="Label_Components" >
				        <fmt:message key="CashDepositTxn.DepositorMobileNo"/>
			            </Label>
			             <Label  id="CDTransactionLabel7" styleclass="Label_Components_one"   >
				            <mba:out value="${COUNTRY_CODE}"/>
			            </Label>
			            
			            <Input id="DepositorMobileNo"  value="<mbaParams:value key="DepositorMobileNo"/>" styleclass="Migration_CD5" fontsize="15"  maxlength="10"   type="number"  />  
			        </Panel>
			    </Panel>
		    </Panel>
			
			<Panel layout="horizontal" id="Button_Panel" styleclass="Migration_CR4" sepspacing="12">
            	<Button value="Continue" id="ContinueButton" styleclass="Button_All"  type="submit">
                	<fmt:message key="Button.Continue"/>
            	</Button>
           		<Button value="Cancel"   id="CancelButton" styleclass="Button_Cancel"  type="submit">
                	<fmt:message key="Button.Cancel"/>
            	</Button>
        	</Panel>
        </Panel>
    </Panel>
    <mbaParams:mbparam/>
    <mbaParams:sessionKey/>		
</Viewcontainer>
