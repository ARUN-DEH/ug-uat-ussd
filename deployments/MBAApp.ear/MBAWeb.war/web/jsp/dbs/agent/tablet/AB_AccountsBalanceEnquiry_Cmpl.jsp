<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_AccountsBalanceEnquiry_Cmpl" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
        
	<Panel id="BECompletionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="BECompletionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Accounts.BalanceEnquiry"/>
		</Label>
			
		<Panel halign="center" id="BECompletionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="BECompletionPanel3" styleclass="TransactionPanelStyle_Account12">
				<Image left="9%" id="Headerimage1" top="3%" imagesrc="step4_4.png" umeenabled="false" />
        	</Panel>
        	        	
        	<Panel halign="center" id="BECompletionPanel4" layout="vertical" top="25%" sepspacing="0" styleclass="form_details">
        	        	
				<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label id="BECompletionLabel2" styleclass="Label_Components">
						<fmt:message key="Accounts.SelectedAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
               		<Label id="BECompletionLabel3" left="55%" styleclass="Label_Components">
						<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label>
				</Panel>			
			
				<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label id="BECompletionLabel4" styleclass="Label_Components">
						<fmt:message key="Accounts.AvailableBalance"/>
                	</Label>
                	<Label id="BECompletionLabel11" left="55%" styleclass="Label_Components_One">
                	    <mba:out value="${ValueObject1.currencyCode}"/>
                	</Label>
               		<Label id="BECompletionLabel5" styleclass="Label_Components_Two">
						<mba:out value="${ValueObject1.availableBalance}"/>
                	</Label>
				</Panel>
			
				<Panel height="10%" layout="horizontal" sepspacing="10">
					<Label id="BECompletionLabel6" styleclass="Label_Components">
						<fmt:message key="Accounts.LedgerBalance"/>
                	</Label>
                	<Label id="BECompletionLabel12" left="55%" styleclass="Label_Components_One">
                	    <mba:out value="${ValueObject1.currencyCode}"/>
                	</Label>
                	<Label id="BECompletionLabel7" styleclass="Label_Components_Two">
						<mba:out value="${ValueObject1.ledgerBalance}"/>
                	</Label>
				</Panel>
						
				<Panel  height="10%" layout="horizontal" sepspacing="10">
					<Label id="BECompletionLabel8" styleclass="Label_Components">
						<fmt:message key="Accounts.Date"/>
                	</Label>
                	<Label id="BECompletionLabel9" left="55%" styleclass="Label_Components">
						<mba:out value="${ValueObject1.date}"/>
                	</Label>
				</Panel>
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
