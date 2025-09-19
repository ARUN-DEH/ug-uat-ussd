<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_SelfFundTransfer_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
		
	<Panel id="SFTConfirmationPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		<Label id="SFTConfirmationLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.SelfFundTransfer"/>
		</Label>
			
		<Panel id="SFTConfirmationPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="SFTConfirmationPanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="SFTConfirmationPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_T1">
				
				<Panel styleclass="Migration_T2" layout="horizontal" sepspacing="10">
					<Label id="SFTConfirmationLabel2" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
               		<Label id="SFTConfirmationLabel3" styleclass="Migration_Acc7">
						<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label>
				</Panel>
			
				<Panel styleclass="Migration_T2" layout="horizontal" sepspacing="10">
					<Label id="SFTConfirmationLabel4" styleclass="Label_Components">
						<fmt:message key="Transfer.ToAccount"/>
                	</Label>
                	<mba:set var="ToAccount"><mbaParams:value key="ToAccount"/></mba:set>
               		<Label id="SFTConfirmationLabel5" styleclass="Migration_Acc7">
						<mba:out value="${sessionScope.AccountsVO[ToAccount].maskedAcctNumber}"/>
                	</Label>
				</Panel>
			
				<Panel  styleclass="Migration_T2" layout="horizontal" sepspacing="10">
		        	<Label id="SFTConfirmationLabel6" styleclass="Label_Components">
				    	<fmt:message key="Transfer.TransferAmount"/>
			    	</Label>
			    	<Label id="SFTConfirmationLabel7" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	<Label id="SFTConfirmationLabel8" styleclass="Label_Components_Two">
				    	<mbaParams:value key="TransferAmount"/>
			    	</Label>
				</Panel>
			
				<Panel styleclass="Migration_T2" layout="horizontal" sepspacing="10">
					<Label id="SFTConfirmationLabel9" styleclass="Label_Components">
						<fmt:message key="Transfer.Reference"/>
                	</Label>
               		<Label id="SFTConfirmationLabel11"  styleclass="Migration_Acc7">
						<mbaParams:value key="Reference"/>
                	</Label>
				</Panel>
				
	        	<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="SFTConfirmationLabel12" styleclass="Label_Components">
						<fmt:message key="OTP"/>
                	</Label>
                	<Input id="OTP" styleclass="Migration_Acc9"  maxlength="5" type="password" />
				</Panel>
			</Panel> 
			
			<Panel halign="center" sepspacing="15" styleclass="Migration_T3" layout="Horizontal">
				<%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
			
            <Panel layout="horizontal" id="SFTConfirmationPanel5" styleclass="Migration_CR13" sepspacing="12">
                <Button value="Back" id="BackButton" styleclass="Button_All" type="submit">
                	<fmt:message key="Button.Back"/>
                </Button>
                <Button value="Confirm" id="ContinueButton" styleclass="Button_All" type="submit">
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
</mba:otherwise>
</mba:choose>
