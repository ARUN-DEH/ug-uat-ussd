<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 


<Viewcontainer id="AB_AccountsBalanceEnquiry_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
        
	<Panel id="BEConfirmationPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="BEConfirmationLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Accounts.BalanceEnquiry"/>
		</Label>
		
		<Panel id="BEConfirmationPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="BEConfirmationPanel3" styleclass="TransactionPanelStyle_Account12">
				<Image left="9%" id="Headerimage1" top="3%" imagesrc="step4_3.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="BEConfirmationPanel4" layout="vertical" top="25%"  sepspacing="0" styleclass="form_details_Vou">
				
				<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label id="BEConfirmationLabel2" styleclass="Label_Components">
						<fmt:message key="Accounts.SelectedAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
                	<Label id="BEConfirmationLabel3" styleclass="Label_Components">
						<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label>
				</Panel>
			
	        	<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label textalignment="left" id="BEConfirmationLabel4" styleclass="Label_Components">
						<fmt:message key="OTP"/>
                	</Label>
                	<Input id="OTP" styleclass="Input_Style" left="55%" maxlength="5" type="password" width="25%"/>
				</Panel>
				
			</Panel>
			
			<Panel halign="center" sepspacing="15" top="50%" left="20%" layout="horizontal" height="25%">
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			 </Panel>
			
           	<Panel layout="horizontal" id="BEAuthenticatePanel5" left="30%" top="85%" sepspacing="12"  >
                <Button value="Back" styleclass="Button_All" id="BackButton" type="submit">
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
</mba:otherwise>
</mba:choose>
