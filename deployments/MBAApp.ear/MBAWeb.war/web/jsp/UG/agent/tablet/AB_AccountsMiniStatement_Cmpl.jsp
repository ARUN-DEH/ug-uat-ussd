<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_AccountsMiniStatement_Cmpl" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="MSCompletionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="MSCompletionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Accounts.MiniStatement"/>
		</Label>
			
		<Panel id="MSCompletionPanel2" styleclass="TransactionPanelStyle123">
		
			<Panel id="MSCompletionPanel3" styleclass="TransactionPanelStyle_Account12">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_4.png" umeenabled="false" />
        	</Panel>
        	        	
        	<Panel halign="center" id="MSCompletionPanel4" top="10%" sepspacing="0" styleclass="form_details12">
        	        	
				<Table id="MiniStatementTable" top="12%" height="50%" width="100%" border="2" borderradius="3" borderthickness="0" bgcoloronselect="#CD5637" bgcolor1="#2D2D2D" bgcolor2="#878787">
				
					<tHeader headerheight="40%" styleclass="30DSBGColor">
						<Label id="MSCompletionLabel2" styleclass="StatementLabel">
							<fmt:message key="Statement.Date"/>
						</Label>
						<Label id="MSCompletionLabel3" styleclass="StatementLabel">
							<fmt:message key="Statement.TxnAmount"/>
						</Label>
						<Label id="MSCompletionLabel4" styleclass="StatementLabel">
							<fmt:message key="Statement.TxnDesc"/>
						</Label>
						<Label id="MSCompletionLabel5" styleclass="StatementLabel">
							<fmt:message key="Statement.TxnType"/>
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
            			<Label id="MSCompletionLabel6" styleclass="StatementData">
							<mba:out value="${reportData.txnDate}"/>
						</Label>
			 			<Label id="MSCompletionLabel7" styleclass="StatementData">
							<mba:out value="${reportData.currencyCode}"/><mba:out value="${reportData.txnAmt}"/>
						</Label>
			 			<Label id="MSCompletionLabel8" styleclass="StatementData">
							<mba:out value="${reportData.txnDesc}"/>
						</Label>
						<Label id="MSCompletionLabel9" styleclass="StatementData">
							<mba:out value="${reportData.txnType}"/>
						</Label>
				</tRow>
				<mba:set var="classStr" value="${classStr+1}" />
				</mba:forEach>
			</Table>
		</Panel>
			
			<Panel sepspacing="15" left="45%" top="85%">
            	<Button value="Ok" id="OkButton" styleclass="Button_Ok" type="submit">
            		<fmt:message key="Button.OK"/>
                </Button>
            </Panel>
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</Viewcontainer>
