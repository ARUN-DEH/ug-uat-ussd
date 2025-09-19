<%@ include file="AB_IncludeImports.jsp" %>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 

<Viewcontainer id="AB_CustomerRegistration_TnC" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">
	
	<mba:set var="title">
		<fmt:message key="HomePage.Customer.Registration"/>
	</mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Panel halign="center" id="CRPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="CRPanel1"  styleclass="TransactionPanelStyle_CR">
				<Image left="10%" top="3%" id="Headerimage1" imagesrc="step12.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%> 
	
			<Panel halign="center" id="CRPanel2" layout="vertical" top="120"  sepspacing="0" styleclass="form_details_tnc">
				
				<Panel height="120" layout="horizontal" sepspacing="10" >
	                <Label styleclass="Label_Components_CR" id="CRLabel1" >
						<fmt:message key="Customer.Registration.TnC"/> 
                	</Label>
                	<Panel layout="horizontal" styleclass="Label_Components_tnc" vscrollable="true" showscrollbar="true">
                	<Label  styleclass="Label_Components"  id="CRLabel1">
						<mba:out value="${ValueObject2.tc}"/>
                	</Label>
                	</Panel>
                	
				</Panel>  
			
				<Panel height="50" layout="horizontal">
					<Label  id="CRLabel2" styleclass="Label_Components_CR">
						<fmt:message key="BlueCash.OTP"/>
                	</Label>
               		<Input styleclass="CR_OTP" id="OTP"  maxlength="5" type="password"/>
				</Panel>
			 
			</Panel>
			
			<Panel halign="center" sepspacing="15" top="60%" left="20%" layout="horizontal"  height="25%">
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
				
           	<Panel layout="horizontal" id="Button_Panel" left="30%" top="85%" sepspacing="12">
				<Button value="Back" styleclass="Button_All" id="BackButton" type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue" id="ContinueButton" styleclass="Button_All" type="submit">
      				<fmt:message key="Button.Accept"/>
				</Button>
				<Button value="Cancel" id="CancelButton" styleclass="Button_Cancel" type="submit">
      			<fmt:message key="Button.Decline"/>
      			</Button>         
			</Panel>
			
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>
</mba:otherwise>
</mba:choose>
