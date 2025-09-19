<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_AirtimeAcc2MobDirectTopUp_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="ATMDirectCnfmPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		<Label id="ATMDirectCnfmLabel1"  sepspacing="0" styleclass="Migration_AT3">
			<fmt:message key="Airtime.Acc2MobDirect"/>
		</Label>

		<Panel id="ATMDirectCnfmPanel2" sepspacing="2" styleclass="TransactionPanelStyle123">
			
			<Panel id="ATMDirectCnfmPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false"/>
			</Panel>
			
			<%@ include file="AB_Error.jsp" %>
			
			<Panel halign="center" id="ATMDirectCnfmPanel4" layout="vertical"   sepspacing="0" styleclass="Migration_Acc8">
	
				<Panel styleclass="Migration_LO6" layout="horizontal" sepspacing="10"  >
					<Label id="ATMDirectCnfmLabel2" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
               		<Label id="ATMDirectCnfmLabel3" styleclass="Label_Components">
						<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label>
				</Panel>
			
				<Panel styleclass="Migration_LO6" layout="horizontal" sepspacing="10"  >
					<Label  id="ATMDirectCnfmLabel4" styleclass="Label_Components" >
						<fmt:message key="Airtime.MNO"/>
                	</Label>
                	 <mba:set var="MNO"><mbaParams:value key="MNO"/></mba:set>
						<mba:forEach items="${ValueObject7}" var="mno">
						<mba:if test="${mno.name eq MNO}">
                    		<Label id="WMLabel6" styleclass="Label_Components">
					    		<mba:out value="${mno.description}"/>
                    		</Label>
                    	</mba:if>
						</mba:forEach>
				</Panel>
			
				<Panel styleclass="Migration_LO6" layout="horizontal" sepspacing="10"  >
					<Label  id="ATMDirectCnfmLabel6"  styleclass="Label_Components">
						<fmt:message key="Airtime.MobileNo"/>
                	</Label>
               		<Label id="ATMDirectCnfmLabel7" styleclass="Label_Components_one">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Label id="ATMDirectCnfmLabel11" styleclass="Label_Components_Two">
						<mbaParams:value key="BeneficiaryMobileNo"/>
                	</Label> 
				</Panel>
				
				<Panel  styleclass="Migration_LO6" layout="horizontal" sepspacing="10"  >
		        	<Label  id="ATMDirectCnfmLabel8"  styleclass="Label_Components">
				    	<fmt:message key="Airtime.AirtimeValue"/>
			    	</Label>
			    	
			    	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			     		
			     	<Label  id="ATMDirectCnfmLabel9"  styleclass="Label_Components_Two">
				    	<mbaParams:value key="Amount"/>
			    	</Label>
				</Panel>
				
			
	        	<Panel styleclass="Migration_AT1" layout="horizontal" sepspacing="10">
					<Label id="ATMDirectCnfmLabel10" styleclass="Label_Components" >
						<fmt:message key="OTP"/>
                	</Label>
                	<Input id="OTP" styleclass="Migration_Acc9"  maxlength="5" type="password" />
				</Panel>
			
			</Panel>
			
			<Panel halign="center" sepspacing="15" styleclass="Migration_AT2" layout="Horizontal">
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
           	
           	<Panel layout="horizontal" id="ATMDirectCnfmPanel5" styleclass="Migration_CR13" sepspacing="12">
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

