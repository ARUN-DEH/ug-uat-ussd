<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_PrepaidServicesAcc2Voucher_Auth" layout="vertical" styleSheet="test">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_PrepaidServices.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Prepaid.Services.Acc2Voucher"/>
		    </Label>
		</Panel>

		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="PrepaidTransactionPanelStyle_1">
				<%@ include file="AB_Account_BreadCrumb_Step1.jsp"%>
			</Panel>
	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Cust.Auth.UniqueIdentifierType"/>
                </Label>
               <Select id="ATYPE" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
                	<Option value="-1"><fmt:message key="Select.Select"/></Option>
                	<mba:forEach items="${ValueObject1}" var="uidt">
	                	<mba:set var="uidtype"><mbaParams:value key="ATYPE"/></mba:set>
	                	<Option value="<mba:out value="${uidt.name}"/>"
	                		<mba:if test='${uidtype eq uidt.name}'>
								selected="1"
							</mba:if>	
	    	            ><mba:out value="${uidt.name}"/></Option>
	        	    </mba:forEach>   
            	</Select>
			</Panel>
	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="43%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Cust.Auth.UniqueIdentifier"/>
                </Label>
                <Input id="AID" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="15" name="input" placeholder="" type="text" width="23%" />
			</Panel>
	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="57%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Cust.Auth.AuthenticationType"/>
                </Label>
                <Select id="AUTYPE" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
              		<Option value="-1"><fmt:message key="Select.Select"/></Option>
              		<mba:forEach items="${ValueObject2}" var="at">
              			<mba:set var="authenticationType"><mbaParams:value key="AUTYPE"/></mba:set>
              			<Option value="<mba:out value="${at.name}"/>"
              				<mba:if test='${authenticationType eq at.name}'>
							selected="1"
							</mba:if>
              			><mba:out value="${at.name}"/></Option>       
              		</mba:forEach>		
            	</Select>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="71%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Cust.Auth.OTP"/>
                </Label>
                <Input id="PIN" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="4" name="input" placeholder="" type="password" width="23%" />
			</Panel>
					
            <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="87%" width="100%">
				<Button value="Authenticate" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="34%" styleClass="Button_all" valign="middle" width="18%" type="submit">
					<fmt:message key="Button.Authenticate"/>
                </Button>
                <!-- <Button value="Cancel" bgColor="#BDBDBD" fontColor="#B9B9B9" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" styleClass="Button_all_cancel" valign="middle" width="15%" type="submit">
					<fmt:message key="Button.Cancel"/>
                </Button>-->
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</ViewContainer>