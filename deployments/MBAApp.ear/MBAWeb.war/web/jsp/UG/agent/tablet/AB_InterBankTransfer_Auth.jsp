<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_InterBankTransfer_Auth" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    </jsp:include> 
	
	<Panel id="IATAuthenticatePanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="IATAuthenticateLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.InterBankTransfer"/>
		</Label>
		
		<Panel id="IATAuthenticatePanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="IATAuthenticatePanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_1.png" umeenabled="false"/>
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="IATAuthenticatePanel4" layout="vertical"  sepspacing="0" styleclass="Migration_CR3"  >
		    	<%@ include file="AB_Identification.jsp"%>
	        </Panel>
	
       		<Panel layout="horizontal" id="IATAuthenticatePanel5" styleclass="Migration_CR4" sepspacing="12">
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