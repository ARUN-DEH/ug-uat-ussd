<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_OpenAccount_Txn" layout="vertical" styleSheet="test">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_OpenAccount.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
            <Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
                <fmt:message key="OpenAccount.Account.Opening"/>
            </Label>
        </Panel>
       	<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="OpenAccountPanelStyle_1">
				<%@ include file="AB_Cash_BreadCrumb_Step1.jsp"%>
            </Panel> 
            <Panel height="10%" layout="Horizontal" left="1%" top="25%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
				     <fmt:message key="OpenAccount.First.Name"/>
                </Label>
                <Input id="FirstName" autofocus="0" borderStyle="rounded" fontSize="15" left="24%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
						<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
				               	<fmt:message key="OpenAccount.Last.Name"/>
                        </Label>
                <Input id="LastName" autofocus="0" borderStyle="rounded" fontSize="15" left="69%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
	        </Panel>
			<Panel height="10%" layout="Horizontal" left="1%" top="37%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Address.1"/>
                </Label>
                <Input id="Address1" autofocus="0" borderStyle="rounded" fontSize="15" left="24%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
				      <fmt:message key="OpenAccount.Address.2"/>
                </Label>
                <Input id="Address2" autofocus="0" borderStyle="rounded" fontSize="15" left="69%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
		   </Panel>
		
		    <Panel height="10%" layout="Horizontal" left="1%" top="49%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.City"/>
                </Label>
                <Input id="City" autofocus="0" borderStyle="rounded" fontSize="15" left="24%" maxlength="15" name="input" placeholder="" type="text" width="25%" />	
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.State"/>
                </Label>
                <Input id="State" autofocus="0" borderStyle="rounded" fontSize="15" left="69%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
		    </Panel>
		     <Panel height="10%" layout="Horizontal" left="1%" top="61%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Country"/>
                </Label>
                <Input id="Country" autofocus="0" borderStyle="rounded" fontSize="15" left="24%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Account.Type"/>
                </Label>	
				<Select id="AccountType" fontSize="16" left="69%" name="selectbox" placeholder="Select" viewMode="picker" width="25%">
                  <Option value="-1"><fmt:message key="Select.Select"/></Option>
                	<mba:forEach items="${ValueObject5}" var="ids">
	                	<mba:set var="identityType"><mbaParams:value key="AccountType"/></mba:set>
						<Option value="<mba:out value="${ids.acctType}"/>"
	                		<mba:if test='${identityType eq ids.acctType}'>
								selected="1"
							</mba:if>	
	    	            ><mba:out value="${ids.acctType}"/></Option>
	        	    </mba:forEach>   
            	</Select>
			</Panel>
			<Panel height="10%" layout="Horizontal" left="1%" top="73%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="3%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Identification.Number"/>
                </Label>
                <Input id="IdentificationNumber" autofocus="0" borderStyle="rounded" fontSize="15" left="24%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
				<Label fontColor="#FFFFFF" fontSize="14" fontStyle="normal" id="HeaderLabel112" left="52%" top="10%" valign="middle">
					<fmt:message key="OpenAccount.Mobile.No"/>
                </Label>
                <Input id="MobileNumber" autofocus="0" borderStyle="rounded" fontSize="15" left="69%" maxlength="15" name="input" placeholder="" type="text" width="25%" />
		   </Panel>
		    <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="87%" width="100%">
                 <Button value="Continue" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal"  left="34%" styleClass="Button_all" type="submit" valign="middle" width="18%">
				   <fmt:message key="Button.Continue"/>
                 </Button>
                 <Button anchor="AB_dashb" bgColor="#BDBDBD" fontColor="#B9B9B9" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" styleClass="Button_all_cancel" valign="middle" width="15%">
				   <fmt:message key="Button.Cancel"/>
				 </Button> 
            </Panel>
        </Panel>
    </Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</ViewContainer>		                    
		
	