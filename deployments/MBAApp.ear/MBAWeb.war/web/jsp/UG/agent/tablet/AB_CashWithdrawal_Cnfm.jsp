<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 

<Viewcontainer id="AB_CashWithdrawal_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Cash.Withdrawal"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="CWCnfmPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Label styleclass="HeaderLabel"  id="CWCnfmLabel2" sepspacing="0" >
			<fmt:message key="HomePage.Cash.Withdrawal"/>
		</Label>
		
		<Panel id="CWCnfmPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="LPanel"  styleclass="TransactionPanelStyle_CW">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false"/>
			</Panel>
	    	
	    	<%@ include file="AB_Error.jsp"%> 	
			
			<Panel halign="center" id="CWCnfmPanel3"  layout="vertical" top="25%"  sepspacing="0" styleclass="form_details"  >
	
	    		<Panel height="50" layout="horizontal"  sepspacing="10" >
					<Label   id="CWCnfmLabel3"  styleclass="Label_Components">
						<fmt:message key="CashWithdrawal.FromAccount"/>
                	</Label>
                	<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
                 	<Label   id="CWCnfmLabel4" styleclass="Label_Components">
						<mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/>
                	</Label> 
          		</Panel>
			
				<Panel  height="50" layout="horizontal" sepspacing="10"  >
		        	<Label  id="CWCnfmLabel5"  styleclass="Label_Components">
				    	<fmt:message key="CashWithdrawal.Amount"/>
			    	</Label>
			    
			    	<Label  id="CWCnfmLabel6" styleclass="Label_Components_One" >
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	<Label  id="CWCnfmLabel7"  styleclass="Label_Components_Two">
				    	<mbaParams:value key="Amount"/>
			    	</Label>
			     
				</Panel>
			
				<Panel height="50" layout="horizontal" >
					<Label  id="CWCnfmLabel8" styleclass="Label_Components">
						<fmt:message key="OTP"/>
                	</Label>
               		<Input id="OTP" styleclass="Input_Style"  maxlength="5"   type="password"  width="25%" />
				</Panel>
			 	
	     	</Panel>
	     	<Panel halign="center" sepspacing="15" top="54%" height="25%" left="20%" layout="Horizontal" valign="middle"  >
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			 </Panel>
		
			<Panel layout="horizontal" id="Button_Panel" sepspacing="15" left="30%" top="85%">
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
