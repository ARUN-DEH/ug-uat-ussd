<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_InterAccountTransfer_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
		
	<Panel id="IATConfirmationPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		<Label id="IATConfirmationLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.InterAccountTransfer"/>
		</Label>
			
		<Panel id="IATConfirmationPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="IATConfirmationPanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="IATConfirmationPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_T1">
			
				<Panel styleclass="Migration_T7" layout="horizontal" sepspacing="10">
					<Label id="IATConfirmationLabel2" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
               		<Label id="IATConfirmationLabel3"  styleclass="Migration_Acc7">
						<mba:forEach items="${sessionScope.AccountsVO}" var="accounts">
					<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>		
                				<mba:if test="${FromAccount eq accounts.value.acctNumber}">
	                				
	                					<mba:out value="${accounts.value.maskedAcctNumber}"/>
	                					
	                				</mba:if>
							
						 </mba:forEach>
                	</Label>
				</Panel>
			
				<Panel styleclass="Migration_T7" layout="horizontal" sepspacing="10">
					<Label id="IATConfirmationLabel4" styleclass="Label_Components">
						<fmt:message key="Transfer.ToAccount"/>
                	</Label>
               		<Label id="IATConfirmationLabel5"  styleclass="Migration_Acc7">
						<mbaParams:value key="ToAccount"/>
                	</Label>
				</Panel>
			
				<Panel  styleclass="Migration_T7" layout="horizontal" sepspacing="10">
		        	<Label id="IATConfirmationLabel6" styleclass="Label_Components">
				    	<fmt:message key="Transfer.TransferAmount"/>
			    	</Label>
			     	<Label id="IATConfirmationLabel7" styleclass="Label_Components_One">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			     	<Label id="IATConfirmationLabel8" styleclass="Label_Components_Two">
				    	<mbaParams:value key="TransferAmount"/>
			    	</Label>
				</Panel>
			
				<Panel styleclass="Migration_T7" layout="horizontal" sepspacing="10">
					<Label id="IATConfirmationLabel9" styleclass="Label_Components">
						<fmt:message key="Transfer.FAReference"/>
                	</Label>
               		<Label id="IATConfirmationLabel11"  styleclass="Migration_Acc7">
						<mbaParams:value key="FromAccountReference"/>
                	</Label>
				</Panel>
					
				<Panel styleclass="Migration_T7" layout="horizontal" sepspacing="10">
					<Label id="IATConfirmationLabel12" styleclass="Label_Components">
						<fmt:message key="Transfer.TAReference"/>
                	</Label>
               		<Label id="IATConfirmationLabel13"  styleclass="Migration_Acc7">
						<mbaParams:value key="ToAccountReference"/>
                	</Label>
				</Panel>
				
	        	<Panel styleclass="Migration_T8" layout="horizontal" sepspacing="10">
					<Label id="IATConfirmationLabel14" styleclass="Label_Components">
						<fmt:message key="OTP"/>
                	</Label>
                	<Input id="OTP" styleclass="Migration_Acc9"  maxlength="5" type="password" />
				</Panel>
			</Panel> 
			
			<Panel halign="center" sepspacing="15"  layout="Horizontal" height="24%" top="66%" left="20%">
		    	<%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
			
           	<Panel layout="horizontal" id="IATConfirmationPanel5" styleclass="Migration_CR13" sepspacing="12">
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
