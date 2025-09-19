<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_AccountToWallet_Cnfm" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="WMPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		
		<Label id="A2WLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="WM.A2W"/>
		</Label>
		
		<Panel id="WMPanel1" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel  halign="left" id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
			</Panel>
        	
        		<Panel id="error">
			<%@ include file="AB_Error.jsp"%>
			</Panel>   	     	
        	
			<Panel halign="center"  id="WMPanel2" vscrollable="true" showscrollbar="true" layout="vertical"  sepspacing="0" styleclass="Migration_W14"  >
        	        	
				<Panel  styleclass="Migration_LO6"  layout="horizontal"  sepspacing="10" >
					<Label  id="A2WLabel2" styleclass="Label_Components" >
						<fmt:message key="Wallet.FromAccount"/>
					</Label>
					<Label id="A2WLabel3" styleclass="Label_Components">
						<mba:out value="${ValueObject2.accountNo}"/>
					</Label>
				</Panel>			
			
				<Panel layout="horizontal" height="50" sepspacing="10" >
					<Label id="A2WLabel4" styleclass="Label_Components" >
						<fmt:message key="Wallet.MyRemarks"/>
					</Label>
				<Panel layout="horizontal" height="50" sepspacing="10"  vscrollable="true" showscrollbar="true">	
					<Label  id="A2WLabel5" styleclass="Label_Components" >
						<mbaParams:value key="MyRemarks"/>
					</Label>
				</Panel>
				</Panel>
				
				<Panel styleclass="Migration_LO6" layout="horizontal"   sepspacing="10">
					<Label  id="A2WLabel6" styleclass="Label_Components">
						<fmt:message key="Wallet.ToWallet"/>
					</Label>
					
					<mba:set var="ToWallet"><mbaParams:value key="ToWallet"/></mba:set>
					<mba:forEach items="${ValueObject1}" var="wallet">
						<mba:if test="${wallet.walletId eq ToWallet}">
				   			<Label  id="A2WLabel7" styleclass="Label_Components">
								<mba:out value="${wallet.walletName}"/>
							</Label>
						</mba:if>
					</mba:forEach>
				</Panel>
						
				<Panel  height="50" layout="horizontal" sepspacing="10">
					<Label  id="A2WLabel8" styleclass="Label_Components">
						<fmt:message key="Wallet.WalletRemarks"/>
					</Label>
					<Panel layout="horizontal" height="50" sepspacing="10"  vscrollable="true" showscrollbar="true">
				   <Label  id="A2WLabel9" styleclass="Label_Components">
						<mbaParams:value key="WalletRemarks"/>
					</Label>
					</Panel>
				</Panel>
			
				<Panel styleclass="Migration_LO6" layout="horizontal" >
					<Label  id="A2WLabel10" styleclass="Label_Components">
						<fmt:message key="Wallet.AmountTransfer"/>
					</Label>
				   <Label  id="A2WLabel11"  styleclass="Label_Components_One">
						 <mba:out value="${sessionScope.loginVO.currencyCode}"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" id="HeaderLabel112"  styleclass="Migration_W15" >
						<mbaParams:value key="AmountToTransfer"/>
					</Label>
				</Panel>
				
				<Panel  styleclass="Migration_otp2" layout="horizontal"  sepspacing="10">
					<Label  id="A2WLabel12" styleclass="Label_Components">
						<fmt:message key="Wallet.OTP"/>
					</Label>
					<Input id="OTP" styleclass="CR_OTP" maxlength="5"   type="password"   />
				</Panel>
			</Panel>
			
			<Panel halign="center" sepspacing="15"  layout="horizontal" styleclass="Migration_W16"  >
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			 </Panel>
			 
			 <Input id="SMS" autofocus="0" borderstyle="rounded" styleclass="Migration_W17"  placeholder="Enter Mobile Number"  fontsize="15" maxlength="10" type="number"/>
			 
			
			<Panel layout="horizontal" id="Button_Panel" sepspacing="15" styleclass="Migration_CR13">
				<Button value="Back" id="BackButton" styleclass="Button_All"  type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue"  id="ContinueButton" styleclass="Button_All"  type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel" id="CancelButton"  styleclass="Button_Cancel"   type="submit">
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
