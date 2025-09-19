<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_Help_CashDeposit" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
	
	<mba:set var="title"><fmt:message key="HomePage.Help"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
	
		<Panel halign="center" id="HelpPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Label styleclass="HelpPageLabel" id="Helplabel">
					<fmt:message key="Help.CashDeposit"/>
                </Label>
        	</Panel>
        	        	
				<Panel layout="vertical" halign="center" sepspacing="10" height="100%" top="110" vscrollable="true" showscrollbar="true">
					<Label hight="80%" width="80%" fontstyle="16" styleclass="Help_Ans" >
						<fmt:message key="CashDeposit.Msg"/>
                	</Label>
                 </Panel>  
                  
			    <Panel>
			    	<Button value="Ok"  id="OKButton" left="40%" top="80%" styleclass="Button_Ok"  type="submit">
			        	<fmt:message key="Button.OK"/>
			        </Button>
                </Panel>
                
		</Panel>
    </Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
