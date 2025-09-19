<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_PayBillerAcc2Acc_Cnfm" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

		<mba:set var="title"><fmt:message key="HomePage.Pay.Biller"/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
		</jsp:include> 
	    
	    <Panel id="PBPanel"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
			
			<Label styleclass="HeaderLabel"  id="PBLabel" sepspacing="0" >
				<fmt:message key="PayBiller.Acc2Acc"/>
			</Label>			
		
		<Panel id="PBPanel1" sepspacing="0" styleclass="TransactionPanelStyle123">		
			
			<Panel id="LPanel" styleclass="TransactionPanelStyle_PB">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false"/>
        	</Panel>       	        	
        	
        		<Panel id="error">
			<%@ include file="AB_Error.jsp"%>
			</Panel>   	        	
        	
        	<Panel halign="center" id="PBPanel2" layout="vertical"  sepspacing="0" styleclass="Migration_Acc8"  >
        	        		
			<Panel styleclass="Migration_CD7" layout="horizontal" sepspacing="10">
				<Label id="PBLabel1" styleclass="Label_Components_Bluecash">
					<fmt:message key="PayBiller.FromAccount"/>
                </Label>
                <mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
               	<Label  id="PBLabel2" styleclass="Label_Components" >
					<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                </Label>
			</Panel>			
			
			<Panel  styleclass="Migration_CD7" layout="horizontal"  sepspacing="10">
				<Label id="PBLabel3" styleclass="Label_Components_Bluecash" >
					<fmt:message key="PayBiller.Selected.Biller"/>
                </Label>
                
                <mba:set var="Billers"><mbaParams:value key="Billers"/></mba:set>
				<mba:forEach items="${ValueObject6}" var="ids">
				<mba:if test="${ids.billerId eq Billers}">
             	<Label id="PBLabel4" styleclass="Label_Components_billername" >
					<mba:out value="${ids.billerName}"/>
                </Label>
                </mba:if>
                </mba:forEach>
			</Panel>			
			
			<Panel styleclass="Migration_CD7" layout="horizontal"  sepspacing="10">
				<Label  id="PBLabel5" styleclass="Label_Components_Bluecash" >
					<fmt:message key="PayBiller.BillerReference"/>
                </Label>
                <Label  id="PBLabel6" styleclass="Label_Components_billername" >
					<mbaParams:value key="BID"/>
                </Label>
			</Panel>
			
			<%-- <Panel styleclass="Migration_CD7" layout="horizontal"  sepspacing="10">
				<Label  id="PBLabel5" styleclass="Label_Components" >
					<fmt:message key="PayBiller.CustomerReference"/>
                </Label>
                <Label  id="PBLabel6" styleclass="Label_Components" >
					<mbaParams:value key="CustID"/>
                </Label>
			</Panel> --%>
						
			<Panel styleclass="Migration_CD7" layout="horizontal"  sepspacing="10">
				<Label  id="PBLabel7" styleclass="Label_Components_Bluecash" >
				<fmt:message key="PayBiller.BillAmount"/>
                </Label>
                <Label id="SFTConfirmationLabel7" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
               	<Label  id="PBLabel8" styleclass="Label_Components_Two" >
				<mbaParams:value key="Amount"/>
                </Label>
			</Panel>			
			
			<Panel styleclass="Migration_otp2" layout="horizontal"  sepspacing="10">
				<Label  id="PBLabel9" styleclass="Label_Components_Bluecash" >
					<fmt:message key="OTP"/>
                </Label>
              	<Input id="OTP" styleclass="CR_OTP" maxlength="5"   type="password"  />
			</Panel>			
			
		</Panel>
			 
			 <Panel halign="center" sepspacing="15"  layout="horizontal"  styleclass="Migration_P1"  >
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			 </Panel>
			 
			 <Panel layout="horizontal" id="Button_Panel" styleclass="Migration_CR13"  sepspacing="12"  >
				<Button value="Back"   styleclass="Button_All"  id="HeaderLabel112"  type="submit">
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
