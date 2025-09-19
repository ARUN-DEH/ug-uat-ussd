<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_WalletToWallet_Cnfm" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
	<mba:set var="title"><fmt:message key="HomePage.Wallet.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		
		<Label styleclass="HeaderLabel" id="WMLabel" sepspacing="0">
			<fmt:message key="WM.W2W"/>
		</Label>
		
		<Panel id="LoginPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
        	</Panel>
        	
        	<Panel id="error">
			<%@ include file="AB_Error.jsp"%>
			</Panel>  	
        	        	
        	<Panel halign="center"  id="WMPanel2" vscrollable="true" showscrollbar="true" layout="vertical"  sepspacing="0" styleclass="Migration_W6"  >
        	        	
			    <Panel  styleclass="Migration_LO6" layout="horizontal"  sepspacing="10"  >
				    <Label  id="WMLabel1" styleclass="Label_Components" >
					    <fmt:message key="Wallet.FromWallet"/>
                    </Label>
                
                    <Label id="WMLabel2"  styleclass="Label_Components" ><!--
					    <mbaParams:value key="FromWallet"/>
                    -->
                     <mba:out value="${ValueObject2.walletName}"/>
                    </Label>
			    </Panel>	
			
			<Panel  height="50" layout="horizontal" sepspacing="10">
					<Label  id="WMLabel3" styleclass="Label_Components">
						<fmt:message key="Wallet.WalletRemarks"/>
					</Label>
					<Panel layout="horizontal" height="50" sepspacing="10"  vscrollable="true" showscrollbar="true">
				   <Label  id="WMLabel4" styleclass="Label_Components">
						<mbaParams:value key="WalletRemarks"/>
					</Label>
					</Panel>
				</Panel>
				
			    
			    <Panel styleclass="Migration_LO6" layout="horizontal"  sepspacing="10">
				    <Label  id="WMLabel5" styleclass="Label_Components" >
					    <fmt:message key="Wallet.ToWallet"/>
                    </Label>
                    
                    <mba:set var="ToWallet"><mbaParams:value key="ToWallet"/></mba:set>
						<mba:forEach items="${ValueObject1}" var="wallet">
						<mba:if test="${wallet.walletId eq ToWallet}">
                    		<Label id="WMLabel6" styleclass="Label_Components">
					    		<mba:out value="${wallet.walletName}"/>
                    		</Label>
                    	</mba:if>
						</mba:forEach>
			    </Panel>
						
			
			    <Panel styleclass="Migration_LO6" layout="horizontal" sepspacing="10" >
				    <Label  id="WMLabel7" styleclass="Label_Components" >
					    <fmt:message key="Wallet.AmountTransfer"/>
                    </Label>
                    <Label  id="WMLabel8" styleclass="Label_Components_One"   >
				        <mba:out value="${sessionScope.loginVO.currencyCode}"/>
			        </Label>
			        <Label id="WMLabel9" styleclass="Label_Components_Two"   >
				        <mbaParams:value key="AmountToTransfer"/>
			        </Label>
			    </Panel>
			
			    <Panel  styleclass="Migration_otp2" layout="horizontal"   sepspacing="10">
				    <Label  id="WMLabel10" styleclass="Label_Components" >
					    <fmt:message key="Wallet.OTP"/>
                    </Label>
                    <Input id="OTP" styleclass="CR_OTP" maxlength="5"  type="password"  />
			    </Panel>
			</Panel>
			
		    <Panel halign="center" sepspacing="15" layout="horizontal"  styleclass="Migration_W7"  >

				<Panel   styleclass="Migration_Acc16" >
					<Label  styleclass="Migration_W8"   id="MsgLabel1" >
						<fmt:message key="Message.a"/>
					</Label>
					<Label styleclass="Migration_W9"   id="MsgLabel2" >
						<fmt:message key="Message.b"/>
					</Label>
				</Panel>
				
				<Panel   styleclass="Migration_Acc19"  halign="center" >
					<Panel layout="horizontal"  styleclass="Migration_Acc20"  >
            
  					<mba:set var="email"><fmt:message key="EmailCheckBox"/></mba:set>
  					<mba:set var="chk" value="0"></mba:set> 
  					<mba:if test="${email eq '1'}">
  						<mba:set var="chk" value="1"></mba:set>
   					</mba:if>

						<Input id="EmailCheckBox" type="checkbox"    checked="${chk}"  styleclass="Migration_Acc21"  imageon="red1.png" imageoff="icon1.png" value="1" />
						<Label styleclass="Label_DM1"   id="EmailLabel" >
							<fmt:message key="Message.Email"/> 
						</Label>
					</Panel>
					
					<Panel layout="horizontal"  styleclass="Migration_V7"  >

					<mba:set var="sms"><fmt:message key="SmsCheckBox"/></mba:set>
					<mba:set var="brk" value="0"></mba:set> 
					<mba:if test="${sms eq '1'}">
						<mba:set var="brk" value="1"></mba:set>
					</mba:if>

						<Input id="SmsCheckBox" type="checkbox" checked="${brk}"  styleclass="Migration_Acc21" imageon="red1.png" imageoff="icon1.png" value="1" />
						<Label  styleclass="Label_DM1"  id="SMSLabel" >
							<fmt:message key="Message.SMS"/> 
						</Label>
					</Panel>
				</Panel>

				<Panel  styleclass="Migration_Acc16" >
					<Input id="Email" <%-- value="<mbaParams:value key="Email"/>" --%>  borderstyle="rounded" halign="left" placeholder="Agent1 EMail ID"  maxlength="50"  styleclass="Migration_W10" type="text"/>
				</Panel>

			</Panel>
			 
			<Input id="SMS" styleclass="Migration_W11"  placeholder="Agent1 Mobile No" maxlength="10"  type="number"/>
			
			<Input id="SMSOne" styleclass="Migration_W12"  placeholder="Agent2 Mobile No" maxlength="10"  type="number"/> 
			
			<Input id="EmailOne" styleclass="Migration_W13"  placeholder="Agent2 EMail ID" maxlength="50" type="text"  />
			
		    <Panel layout="horizontal" id="Button_Panel" styleclass="Migration_CR13"  sepspacing="12"  >
				
				<Button value="Back" styleclass="Button_All"  id="HeaderLabel112"  type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				
				<Button value="Continue"  id="HeaderLabel112" styleclass="Button_All"   type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				
				<Button value="Cancel"  id="HeaderLabel112" styleclass="Button_Cancel"  type="submit">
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
