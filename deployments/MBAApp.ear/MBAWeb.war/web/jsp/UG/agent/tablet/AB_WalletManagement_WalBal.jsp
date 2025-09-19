<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_WalletManagement_WalBal" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
	
		<Label styleclass="HeaderLabel" id="HeaderLabel112" sepspacing="0">
			<fmt:message key="WM.WalBal.Enquiry"/>
		</Label>
		
		<Panel id="LoginPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Label  id="HeaderLabel112" styleclass="HelpPageLabel">
					<fmt:message key="WM.WalBal"/>
                </Label>
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%>
        	        	
        	<Panel halign="center" id="LoginPanel" layout="vertical"   sepspacing="0" styleclass="Migration_LO4"  >
        	        	
				<Panel  styleclass="Migration_CR11" layout="horizontal"  sepspacing="10" >
					<Label id="HeaderLabel112" styleclass="Label_Components">
						<fmt:message key="Wallet.Owner"/>
					</Label>
				    <Label id="HeaderLabel112" styleclass="Label_Components">
						 <mba:out value="${ValueObject1.walletOwner}"/> 
					</Label>
				</Panel>			
			
				<Panel  styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label id="HeaderLabel112" styleclass="Label_Components">
						<fmt:message key="Wallet.Id"/>
					</Label>
				    <Label id="HeaderLabel112" styleclass="Label_Components">
						<mba:out value="${ValueObject1.walletId}"/> 
					</Label>
				</Panel>
			
				<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label id="HeaderLabel112" styleclass="Label_Components">
						<fmt:message key="Available.WalletBal"/>
					</Label>
				    <Label id="HeaderLabel112" styleclass="Label_Components">
						<mba:out value="${ValueObject1.availableBalance}"/>
					</Label>
				</Panel>
						
				<Panel  styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
					<Label id="HeaderLabel112" styleclass="Label_Components">
						<fmt:message key="Date.Time"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Label_Components">
						<mba:out value="${ValueObject1.date}"/> 
					</Label>
				</Panel>
			</Panel>
			
            <Panel sepspacing="15"   id="Button_Panel" styleclass="Migration_CR9">
		        <Button value="Ok"  id="OKButton" styleclass="Button_Ok"  type="submit">
			        <fmt:message key="Button.OK"/>
			    </Button>
		    </Panel>
			
		</Panel>
	</Panel>
 	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
