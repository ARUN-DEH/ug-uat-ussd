<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_AccountToWallet_Trans" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
	
	<mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0">

		<Label  id="WMTxn_Label1" styleclass="HeaderLabel"  sepspacing="0" >
			<fmt:message key="WM.A2W"/>
		</Label>
		
		<Panel id="LoginPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
        	</Panel>
            
            <%@ include file="AB_Error.jsp"%>       	
        	        	
        	<Panel halign="center" id="LoginPanel" layout="vertical" top="25%"  sepspacing="0" styleclass="form_details"  >
        	        	
				<Panel  height="50"  layout="horizontal"  sepspacing="10" >
					<Label   id="WMTxn_Label2" styleclass="Label_Components">
						<fmt:message key="Wallet.FromAccount"/>
					</Label>
					
					<Label  id="WMTxn_Label3" styleclass="Label_Components" >
						<mba:out value="${ValueObject2.accountNo}"/>
					</Label>
				</Panel>			
			
				<Panel  height="50" layout="horizontal"  sepspacing="10">
					<Label  id="WMTxn_Label4" styleclass="Label_Components" >
						<fmt:message key="Wallet.MyRemarks"/>
					</Label>
					<Input id="MyRemarks" value="<mbaParams:value key="MyRemarks"/>" styleclass="Input_Style" maxlength="160"   type="text"  width="50%" />
				</Panel>
			
				<Panel height="50" layout="horizontal"  sepspacing="10">
					<Label id="WMTxn_Label5" styleclass="Label_Components" >
						<fmt:message key="Wallet.ToWallet"/>
					</Label>
				    <Select id="ToWallet" fontsize="15"  placeholder="Select" viewmode="picker"  width="48%">
						<mba:forEach items="${ValueObject1}" var="wallet">
						<mba:set var="towallet"><mbaParams:value key="ToWallet"/></mba:set>
						<Option value="<mba:out value="${wallet.walletId}"/>"
							<mba:if test='${towallet eq wallet.walletName}'>
								selected="1"
							</mba:if>	
						><mba:out value="${wallet.walletName}"/></Option>
						</mba:forEach>   
					</Select>
				</Panel>
						
				<Panel  height="50" layout="horizontal"  sepspacing="10">
					<Label  id="WMTxn_Label6" styleclass="Label_Components"  >
						<fmt:message key="Wallet.WalletRemarks"/>
					</Label>
					<Input id="WalletRemarks" value="<mbaParams:value key="WalletRemarks"/>" styleclass="Input_Style" maxlength="160" type="text" />
				</Panel>
			
			
				<Panel height="50" layout="horizontal" >
					<Label  id="WMTxn_Label7" styleclass="Label_Components"  >
						<fmt:message key="Wallet.AmountTransfer"/>
					</Label>
				    <Label  id="WMTxn_Label8" styleclass="Label_Components_one" >
						<mba:out value="${sessionScope.loginVO.currencyCode}"/>
					</Label>
					<Input id="AmountToTransfer" value="<mbaParams:value key="AmountToTransfer"/>" styleclass="Input_Style"  maxlength="17"   type="number"  width="38%" />  
				
				</Panel>
				
				<mba:set var="fromAccount"><mba:out value="${ValueObject2.accountNo}"/></mba:set>
				<Input type="text" id="FromAccount" value="${fromAccount}" hidden="1"/>
				
				<mba:set var="amountCC"><mba:out value="${sessionScope.loginVO.currencyCode}"/></mba:set>
				<Input type="text" id="AmountCC" value="${amountCC}" hidden="1"/>
					
				<mba:set var="agentRegMobile"><mba:out value="${sessionScope.loginVO.msisdn}"/></mba:set>
				<Input type="text" id="AgentRegMobile" value="${agentRegMobile}" hidden="1"/>
			</Panel>
			
			<Panel layout="horizontal" id="Button_Panel" left="35%" top="85%"  sepspacing="12">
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
