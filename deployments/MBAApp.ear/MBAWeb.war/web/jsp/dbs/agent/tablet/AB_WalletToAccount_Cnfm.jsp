<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_WalletToAccount_Cnfm" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Label styleclass="HeaderLabel" id="W2ALabel11" sepspacing="0" >
			<fmt:message key="WM.W2A"/>
		</Label>
		
		<Panel id="LoginPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
		    
		    <Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
        	</Panel>
        	
        	<Panel id="error">
			<%@ include file="AB_Error.jsp"%>
			</Panel>   	
        	        	
        	<Panel halign="center"  id="LoginPanel" vscrollable="true" showscrollbar="true" layout="vertical"   sepspacing="0" styleclass="Migration_W3"  >
        	        	
				<Panel styleclass="Migration_LO6"  layout="horizontal"  sepspacing="10"  >
					<Label  id="W2ALabel12" styleclass="Label_Components" >
						<fmt:message key="Wallet.FromWallet"/>
					</Label>
					
				    <Label  id="W2ALabel13" styleclass="Label_Components">
					    <mba:out value="${ValueObject2.walletName}"/>
					</Label>
				</Panel>			
			
				<Panel  styleclass="Migration_LO6" layout="horizontal"  sepspacing="10">
					<Label  id="W2ALabel14" styleclass="Label_Components">
						<fmt:message key="WM.WalBal"/>
					</Label>
					<Label   styleclass="Label_Components_One" id="W2ALabel15" >
				        <mba:out value="${sessionScope.loginVO.currencyCode}"/> 
			        </Label>
			        <Label   styleclass="Label_Components_Two" id="W2ALabel6" >
				         <mbaParams:value key="WalletBalance"/>
			        </Label> 
				</Panel>
				
				<Panel styleclass="Migration_LO6" layout="horizontal"   sepspacing="10">
					<Label  id="W2ALabel16" styleclass="Label_Components">
						<fmt:message key="Wallet.ToAccount"/>
					</Label>
				   <Label  id="W2ALabel17" styleclass="Label_Components">
						<mbaParams:value key="ToAccount"/>
					</Label>
				</Panel>
						
			    <Panel styleclass="Migration_LO6" layout="horizontal" sepspacing="10">
					<Label  id="W2ALabel18" styleclass="Label_Components">
						<fmt:message key="Wallet.AmountTransfer"/>
					</Label>
				    <Label  id="W2ALabel19"  styleclass="Label_Components_One" >
						<mba:out value="${sessionScope.loginVO.currencyCode}"/>
					</Label>
					<Label  id="W2ALabel10" styleclass="Label_Components_Two">
						<mbaParams:value key="AmountToTransfer"/>
					</Label>
				</Panel>
			
				
				
					<Panel  height="50" layout="horizontal" sepspacing="10">
					<Label  id="W2ALabel11" styleclass="Label_Components">
						<fmt:message key="Wallet.MyRemarks"/>
					</Label>
					<Panel layout="horizontal" height="50" sepspacing="10"  vscrollable="true" showscrollbar="true">
				   <Label  id="W2ALabel112" styleclass="Label_Components">
						<mbaParams:value key="WalletRemarks"/>
					</Label>
					</Panel>
				</Panel>
			
				<Panel  styleclass="Migration_otp2" layout="horizontal"   sepspacing="10">
					<Label id="W2ALabel113" styleclass="Label_Components">
						<fmt:message key="Wallet.OTP"/>
					</Label>
					<Input id="OTP" styleclass="CR_OTP"  maxlength="5"  type="password"  />
				</Panel>
			</Panel>
				
			<Panel halign="center" sepspacing="15"   layout="horizontal" styleclass="Migration_T3"  >
				<%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
			 
			<Input id="SMS" styleclass="Migration_W4"  placeholder="Enter Mobile Number" maxlength="10" type="number"/>
			 
			
			<Panel layout="horizontal" id="Button_Panel" styleclass="Migration_W5"   sepspacing="12"  >
				<Button value="Back"   styleclass="Button_All"  id="BackButton"  type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue"  id="ContinueButton" styleclass="Button_All"   type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel"  id="CancelButton" styleclass="Button_Cancel"  type="submit">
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
