<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_OpenAccount_Cnfm" layout="vertical" styleSheet="test">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_OpenAccount.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
            <Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
                  <fmt:message key="OpenAccount.Account.Opening"/>
            </Label>
        </Panel> 
      	<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="OpenAccountPanelStyle_1">
				<%@ include file="AB_Cash_BreadCrumb_Step2.jsp"%>
            </Panel>
            <Panel height="10%" layout="Horizontal" left="1%" top="25%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.First.Name"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="26%" top="10%" valign="middle">
				    <mbaParams:value key="FirstName"/>
                </Label>
               	<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Last.Name"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="69%" top="10%" valign="middle">
					<mbaParams:value key="LastName"/>
                </Label>
    		</Panel>		
		     <Panel height="10%" layout="Horizontal" left="1%" top="37%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Address.1"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="26%" top="10%" valign="middle">
				    <mbaParams:value key="Address1"/>
                </Label>            		
			    <Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Address.2"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="69%" top="10%" valign="middle">
				    <mbaParams:value key="Address2"/>
                </Label>
                </Panel>
		
		     <Panel height="10%" layout="Horizontal" left="1%" top="49%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.City"/>
                </Label>		
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="26%" top="10%" valign="middle">
					<mbaParams:value key="City"/>
                </Label>				
                <Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.State"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="69%" top="10%" valign="middle">
					<mbaParams:value key="State"/>
                </Label>
        	</Panel>
    		<Panel height="10%" layout="Horizontal" left="1%" top="61%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Country"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="26%" top="10%" valign="middle">
					<mbaParams:value key="Country"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Account.Type"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="69%" top="10%" valign="middle">
					<mbaParams:value key="AccountType"/>
                </Label>
			</Panel>
			<Panel height="10%" layout="Horizontal" left="1%" top="73%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Identification.Number"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="26%" top="10%" valign="middle">
				<mbaParams:value key="IdentificationNumber"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Mobile.No"/>
                </Label>
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="69%" top="10%" valign="middle">
					<mbaParams:value key="MobileNumber"/>
                </Label>
          	</Panel>
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="87%" width="100%">
               <Button type="submit" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" value="Continue" left="34%" styleClass="Button_all" valign="middle" width="18%">
					<fmt:message key="Button.Continue"/>
                </Button>
               <Button anchor="AB_OpenAccount2" bgColor="#BDBDBD" fontColor="#B9B9B9" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" styleClass="Button_all_cancel" valign="middle" width="15%">
				<fmt:message key="Button.Cancel"/>
                </Button> 
            </Panel>
        </Panel>
    </Panel>
    <mbaParams:mbparam/>
    <mbaParams:sessionKey/>
</ViewContainer>           
                        