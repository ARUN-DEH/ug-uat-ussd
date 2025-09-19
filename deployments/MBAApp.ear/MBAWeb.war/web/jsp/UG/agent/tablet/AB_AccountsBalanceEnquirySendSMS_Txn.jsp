<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_AccountsBalanceEnquirySendSMS_Txn" layout="vertical" styleSheet="test">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_Accounts.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				Balance Enquiry
	         </Label>
		</Panel>

		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="TransactionPanelStyle_1_account">
				<%@ include file="AB_Account_BreadCrumb_Step2.jsp"%>
			</Panel>
		
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Accounts.Account"/>
                </Label>
                
                <Select id="FromAccount" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
                	<Option value="-1"><fmt:message key="Select.Select"/></Option>
                	<mba:forEach items="${ValueObject5}" var="accounts">
	                	<mba:set var="account"><mbaParams:value key="FromAccount"/></mba:set>
	                	<Option value="<mba:out value="${accounts.acctNumber}"/>"
	                		<mba:if test='${account eq accounts.acctNumber}'>
								selected="1"
							</mba:if>	
	    	            ><mba:out value="${accounts.acctNumber}"/></Option>
	        	    </mba:forEach>   
            	</Select>
			</Panel>

	        <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="85%" width="100%">
				
				<Button value="SendSMS" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="34%" styleClass="Button_all" valign="middle" width="18%" type="submit">
					<fmt:message key="Button.SendSMS"/>
                </Button>
                
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</ViewContainer>
