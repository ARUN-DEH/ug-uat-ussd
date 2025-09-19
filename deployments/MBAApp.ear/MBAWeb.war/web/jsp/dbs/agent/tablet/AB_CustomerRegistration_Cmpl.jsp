<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_CustomerRegistration_Cmpl" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
	<mba:set var="title"><fmt:message key="HomePage.Customer.Registration"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    <jsp:param name="title" value="${title}"/>
	</jsp:include>
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Panel id="LoginPanel" top="65"  sepspacing="0" styleclass="TransactionPanelStyle123">
			<Panel id="LPanel"  styleclass="TransactionPanelStyle_CR">
				<Image left="10%" top="3%" id="Headerimage1" imagesrc="step13.png" umeenabled="false" />
			</Panel>
	
			
			<Panel halign="center" id="CTVAuthPanel4"  top="120"  sepspacing="0" styleclass="form_details"  >
		
				<Panel sepspacing="10" top="8%" left="6%">
					
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
	                
				</Panel>
				
				<Panel sepspacing="10" top="9%" left="15%">
					<Label id="CRCompletionLabel2" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>
				
				
				
            </Panel>
            
            <Panel sepspacing="15" id="Button_Panel" left="45%"  top="85%">
		        <Button value="Ok"  id="OKButton" styleclass="Button_Ok"  type="submit">
			        <fmt:message key="Button.OK"/>
			    </Button>
		    </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>