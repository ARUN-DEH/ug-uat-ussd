<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_Help_CustomerRegistration" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
	
	<mba:set var="title"><fmt:message key="HomePage.Help"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
	
		<Panel id="HelpPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Label styleclass="HelpPageLabel" id="Helplabel">
					<fmt:message key="Help.CustomerRegistration"/>
                </Label>
        	</Panel>
        	        	
				<Panel layout="vertical" halign="center" sepspacing="10" styleclass="Migration_H1" vscrollable="true" showscrollbar="true">
					<Label  styleclass="Migration_H2" >
						<fmt:message key="Register.Msg"/>
                	</Label>
                 </Panel>  
                  
			    <Panel>
			    	<Button value="Ok"  id="OKButton"  styleclass="Migration_H3"  type="submit">
			        	<fmt:message key="Button.OK"/>
			        </Button>
                </Panel>
                		
		</Panel>
    </Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
