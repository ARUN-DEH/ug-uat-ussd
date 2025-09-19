<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AccountsMiniStatement_Auth" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="MSAuthenticatePanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="MSAuthenticateLabel1"  sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Accounts.MiniStatement"/>
		</Label>
		
		<Panel id="MSAuthenticatePanel2" styleclass="TransactionPanelStyle123">
			
			<Panel id="MSAuthenticatePanel3" styleclass="TransactionPanelStyle_Account12">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_1.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="MSAuthenticatePanel3" layout="vertical" top="25%" sepspacing="0" styleclass="form_details">
		    	<%@ include file="AB_Identification.jsp"%>
	        </Panel>
	
       		<Panel layout="horizontal" id="MSAuthenticatePanel5" left="35%" top="85%" sepspacing="12">
            	<Button value="Authenticate" id="AuthenticateButton" styleclass="Button_All" type="submit">
                	<fmt:message key="Button.Authenticate"/>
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