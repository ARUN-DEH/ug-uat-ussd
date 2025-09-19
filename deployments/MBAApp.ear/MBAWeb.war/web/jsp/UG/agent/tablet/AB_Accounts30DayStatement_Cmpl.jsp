<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_Accounts30DayStatement_Cmpl" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="30DSCompletionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="30DSCompletionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Accounts.30DayStatement"/>
		</Label>
		
		<Panel id="30DSCompletionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="30DSCompletionPanel3" styleclass="TransactionPanelStyle_Account12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_4.png" umeenabled="false" />
        	</Panel>
        	        	
        	<Panel halign="center" id="30DSCompletionPanel4"  sepspacing="0" styleclass="form_details12">
        	        	
				<Table id="30DayStatementTable" styleclass="Migration_Acc13" border="2" borderradius="3" borderthickness="0" bgcoloronselect="#CD5637" bgcolor1="#2D2D2D" bgcolor2="#878787">
				
					<tHeader headerheight="40%" styleclass="30DSBGColor">
						<Label id="30DSCompletionLabel2" styleclass="StatementLabel">
							<fmt:message key="Statement.Date"/>
						</Label>
						<Label id="30DSCompletionLabel3" styleclass="StatementLabel">
							<fmt:message key="Statement.TxnAmount"/>
						</Label>
						<Label id="30DSCompletionLabel4" styleclass="StatementLabel">
							<fmt:message key="Statement.TxnDesc"/>
						</Label>
						<Label id="30DSCompletionLabel5" styleclass="StatementLabel">
							<fmt:message key="Statement.TxnType"/>
						</Label>
						<Label id="30DSCompletionLabel6" styleclass="StatementLabel">
							<fmt:message key="Statement.Balance"/>
						</Label>
					</tHeader>
				
				<mba:set var="classStr" value="0"/> 
					<mba:forEach items="${ValueObject2}" var="reportData">
						<mba:if test= '${classStr % 2 == 0 }'>
							<mba:set var="bgcolor" value="#2D2D2D"/>		
						</mba:if>
						<mba:if test= '${classStr % 2 == 1}'>
							<mba:set var="bgcolor" value="#878787"/>		
						</mba:if>
		
					<tRow rowheight="40%">
            			<Label id="30DSCompletionLabel7" styleclass="StatementData">
							<mba:out value="${reportData.txnDate}"/>
						</Label>
			 			<Label id="30DSCompletionLabel8" styleclass="StatementData">
							<mba:out value="${reportData.currencyCode}"/><mba:out value="${reportData.txnAmt}"/>
						</Label>
			 			<Label id="30DSCompletionLabel9" styleclass="StatementData">
							<mba:out value="${reportData.txnDesc}"/>
						</Label>
						<Label id="30DSCompletionLabel11" styleclass="StatementData">
							<mba:out value="${reportData.txnType}"/>
						</Label>
						<Label id="30DSCompletionLabel12" styleclass="StatementData">
							<mba:out value="${reportData.balance}"/>
						</Label>
				</tRow>
				<mba:set var="classStr" value="${classStr+1}" />
				</mba:forEach>
			</Table>
		</Panel>
			
			<Panel sepspacing="15" left="45%" top="80%">
            	<Button value="Ok" id="OkButton" styleclass="Button_Ok" type="submit">
            		<fmt:message key="Button.OK"/>
                </Button>
            </Panel>
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</Viewcontainer>
