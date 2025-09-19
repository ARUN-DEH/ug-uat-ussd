<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_BlueCash_AccountToVoucher_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"   bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="ATVCnfmPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="ATVCnfmLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="BlueCash.AccountToVoucher"/>
		</Label>

		<Panel id="ATVCnfmPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="ATVCnfmPanel3" styleclass="TransactionPanelStyle_5">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false"/>
			</Panel>
	        
	        	<Panel id="dummy">
			<%@ include file="AB_Error.jsp"%> 
			</Panel>
			
			<Panel halign="center" id="ATVCnfmPanel4" layout="vertical"   sepspacing="0" styleclass="Migration_Acc8">
	
				<Panel styleclass="Migration_LO6" layout="horizontal" sepspacing="10">
					<Label id="ATVCnfmLabel2" styleclass="Label_Components">
						<fmt:message key="BlueCash.Account"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
                	<Label id="ATVCnfmLabel3" styleclass="Label_Components">
                		<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label>              
				</Panel>
	
				<Panel  styleclass="Migration_LO6" layout="horizontal" sepspacing="10">
					<Label id="ATVCnfmLabel4" styleclass="Label_Components">
						<fmt:message key="BlueCash.BeneficiaryMobile"/>
                	</Label>
                 	<Label id="ATVCnfmLabel5" styleclass="Label_Components_One">
				   		<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Label id="ATVCnfmLabel6" styleclass="Label_Components_Two">
						<mbaParams:value key="BeneficiaryMobileNo"/>
               		</Label> 
				</Panel>
			
				<Panel  styleclass="Migration_LO6" layout="horizontal" sepspacing="10">
					<Label id="ATVCnfmLabel7" styleclass="Label_Components">
						<fmt:message key="BlueCash.VoucherAmt"/>
                	</Label>
			     	<Label id="ATVCnfmLabel8" styleclass="Label_Components_One">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
                	<Label id="ATVCnfmLabel9" styleclass="Label_Components_Two">
						<mbaParams:value key="Amount"/>
                	</Label> 
				</Panel>
			
				<Panel styleclass="Migration_otp" layout="horizontal" sepspacing="10">
					<Label id="ATVCnfmLabel11" styleclass="Label_Components">
						<fmt:message key="OTP"/>
                	</Label>
               		<Input id="OTP" styleclass="CR_OTP" maxlength="5" type="password" />
				</Panel>
			</Panel>
					
			<Panel halign="center" sepspacing="15" styleclass="Migration_A2V" layout="horizontal">
	        	<Panel styleclass="Migration_Acc16">
					<Label  styleclass="Migration_V5" id="ATVCnfmLabel12">
						<fmt:message key="Message.a"/>
					</Label>
					<Label styleclass="Migration_V6" id="ATVCnfmLabel13">
						<fmt:message key="Message.b"/>
					</Label>
				</Panel>
				
				<Panel styleclass="Migration_Acc19" halign="center">
					<mba:set var="selected"><fmt:message key="EmailCheckBox"/></mba:set>
					<Panel styleclass="Migration_Acc20">
						
						<mba:set var="check" value="0"></mba:set> 
						<mba:if test ="${selected eq '1'}">
							<mba:set var="check" value="1"></mba:set>
						</mba:if>
						
						<Input  name="EmailCheckBox" type="radio" styleclass="Migration_Acc21" checked="${check}" value="1"/>
						<Label  styleclass="Migration_Acc18" id="CTVCnfmLabel27" >
							<fmt:message key="Message.Email"/>
						</Label>
					</Panel>
					
					<Panel styleclass="Migration_V7">
						<mba:set var="check" value="1"></mba:set> 
						<mba:choose>
							<mba:when test="${selected eq '1'}">
								<mba:set var="check" value="0"></mba:set>
							</mba:when>
							<mba:otherwise>
								<mba:set var="check" value="1"></mba:set>
							</mba:otherwise>
						</mba:choose>
						
						<Input  name="EmailCheckBox" type="radio" styleclass="Migration_Acc21" checked="${check}" value="2"/>
						<Label styleclass="Migration_Acc18" id="CTVCnfmLabel28" >
							<fmt:message key="Message.SMS"/>
						</Label>
					</Panel>
				</Panel>

				<Panel halign="right" styleclass="Migration_MP21">
					<Input id="Email" <%-- value="<mbaParams:value key="Email"/>"  --%> styleclass="Migration_V8"  placeholder="Beneficiary Email ID"  maxlength="50" type="text"/>
					<Input id="IssuerEmail" <%-- value="<mbaParams:value key="IssuerEmail"/>" --%> styleclass="Migration_V9" placeholder="Issuer Email ID"  maxlength="50" type="text"/>
				</Panel>
			</Panel>
                
            <Panel layout="horizontal" id="ATVCnfmButton1" styleclass="Migration_CR13" sepspacing="12">
                <Button value="Back" id="BackButton" styleclass="Button_All" type="submit">
                	<fmt:message key="Button.Back"/>
                </Button>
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
</mba:otherwise>
</mba:choose>
