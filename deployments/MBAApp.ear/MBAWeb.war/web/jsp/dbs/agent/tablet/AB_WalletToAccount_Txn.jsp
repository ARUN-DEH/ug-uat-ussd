<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_WalletToAccount_Txn" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="W2APanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
	    
	    <Label styleclass="HeaderLabel" id="WMTxn_Label1" sepspacing="0">
	    	<fmt:message key="WM.W2A"/>
	    </Label>
	    
	    <Panel id="W2APanel1" sepspacing="0" styleclass="TransactionPanelStyle123">
		    
		    <Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%>       	
        	
        	<Panel halign="center" id="W2APanel2" layout="vertical" top="25%" sepspacing="0" styleclass="form_details">
        	    
        	    <Panel height="50" layout="horizontal" sepspacing="10" >
				    <Label id="WMTxn_Label2" styleclass="Label_Components" >
					    <fmt:message key="Wallet.FromWallet"/>
                    </Label>
                    <Label  id="WMTxn_Label3" styleclass="Label_Components">
					    <mba:out value="${ValueObject2.walletName}"/>
                    </Label>
			    
			    </Panel>			
			
			    <Panel  height="50" layout="horizontal"  sepspacing="10">
				    <Label  styleclass="Label_Components" id="WMTxn_Label4" >
					    <fmt:message key="WM.WalBal"/> 
                    </Label>
                    <Label   styleclass="Label_Components_one" id="WMTxn_Label5" >
				        <mba:out value="${sessionScope.loginVO.currencyCode}"/> 
			        </Label>
			        
			        <Label   styleclass="Label_Components_Two" id="WMTxn_Label51" >
				        <mba:out value="${ValueObject2.availableBalance}"/>
			        </Label>
			    </Panel>
			
				<Panel height="50" layout="horizontal" sepspacing="10">
					<Label styleclass="Label_Components" id="WMTxn_Label7">
						<fmt:message key="Wallet.ToAccount"/>
					</Label>
					
					<Label styleclass="Label_Components" id="WMTxn_Label71">
						<mba:out value="${ValueObject2.accountNo}"/>
					</Label>
				    
				</Panel>
			
				<Panel height="50" layout="horizontal" >
					<Label styleclass="Label_Components" id="WMTxn_Label9">
						<fmt:message key="Wallet.AmountTransfer"/>
					</Label>
				    <Label id="WMTxn_Label10" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			        </Label>
					
					<Input id="AmountToTransfer" styleclass="Input_Style" value="<mbaParams:value key="AmountToTransfer"/>" maxlength="17" type="number" width="38%"/>  
				</Panel>
			
						
				<Panel  height="50" layout="horizontal"   sepspacing="10">
					<Label styleclass="Label_Components"  id="WMTxn_Label11" >
						<fmt:message key="Wallet.MyRemarks"/>
					</Label>
					<Input id="WalletRemarks" value="<mbaParams:value key="WalletRemarks"/>" styleclass="Input_Style" maxlength="160" type="text" width="50%"/>
				</Panel>
				
				<mba:set var="walletBalance"><mba:out value="${ValueObject2.availableBalance}"/></mba:set>
                <Input type="text" id="WalletBalance" value="${walletBalance}" hidden="1"/>
                    
                <mba:set var="toAccount"><mba:out value="${ValueObject2.accountNo}"/></mba:set>
                <Input type="text" id="ToAccount" value="${toAccount}" hidden="1"/>
                    
                <mba:set var="fromWallet"><mba:out value="${ValueObject2.walletId}"/></mba:set>
                <Input type="text" id="FromWallet" value="${fromWallet}" hidden="1"/>
                    
                <mba:set var="amountCC"><mba:out value="${sessionScope.loginVO.currencyCode}"/></mba:set>
                <Input type="text" id="AmountCC" value="${amountCC}" hidden="1"/>
                    
                <mba:set var="agentRegMobile"><mba:out value="${sessionScope.loginVO.msisdn}"/></mba:set>
                <Input type="text" id="AgentRegMobile" value="${agentRegMobile}" hidden="1"/>
				
			</Panel>
			
			<Panel layout="horizontal" id="Button_Panel" left="35%" top="85%" sepspacing="12">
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
