<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_CashWithdrawal_Auth" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">
	<mba:set var="title"><fmt:message key="HomePage.Cash.Withdrawal"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    <jsp:param name="title" value="${title}"/>
	</jsp:include>
	<Panel id="LoginPanel"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Label styleclass="HeaderLabel"  id="CWAuthenticateLabel1" sepspacing="0">
			<fmt:message key="HomePage.Cash.Withdrawal"/>
		</Label>
		
		<Panel id="LoginPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="LPanel"  styleclass="TransactionPanelStyle_CW">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_1.png" umeenabled="false"/>
			</Panel>
	             	
	        <%@ include file="AB_Error.jsp"%> 
	
			<Panel halign="center" id="CWIdentificationPanel" layout="vertical" top="25%"  sepspacing="0" styleclass="form_details"  >
	        	<%@ include file="AB_Identification.jsp"%>
			</Panel>	
        	
        	<Panel layout="horizontal" id="Button_Panel" left="35%" top="85%" sepspacing="12">
            	<Button value="Authenticate" id="AuthenticateButton" styleclass="Button_All"  type="submit">
                	<fmt:message key="Button.Authenticate"/>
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