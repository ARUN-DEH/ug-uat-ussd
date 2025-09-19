<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_OpenAccount_Cmpl" layout="vertical" styleSheet="test">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_OpenAccount.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
            <Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
                  <fmt:message key="OpenAccount.Account.Opening"/>
            </Label>
        </Panel>
        <Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="OpenAccountPanelStyle_1">
				<%@ include file="AB_Cash_BreadCrumb_Step3.jsp"%>
            </Panel>
        <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="35%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="16" fontStyle="normal" halign="center" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				<mbaParams:value key="TRAN_MESSAGE"/>
                </Label>
		</Panel>
		<Panel height="10%" layout="Horizontal" left="2%" top="40%" width="85%">
				<Label fontColor="#FFFFFF" fontSize="15" fontStyle="normal" halign="center" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					 <mbaParams:value key="TRAN_ID"/>
                </Label>
        </Panel>
		<Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="80%" width="100%">
		        <Button value="Ok" type="submit" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" halign="center" left="34%" styleClass="Button_all" valign="middle" width="18%">
				   <fmt:message key="Button.OK"/>
                </Button>
                </Panel>
        </Panel>
   </Panel> 
   <mbaParams:mbparam/>
   <mbaParams:sessionKey/>	
</ViewContainer>
