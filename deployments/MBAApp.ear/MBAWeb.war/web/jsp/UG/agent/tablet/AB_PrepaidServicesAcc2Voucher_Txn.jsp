<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_PrepaidServicesAcc2Voucher_Txn" layout="vertical" styleSheet="test">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_PrepaidServices.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Prepaid.Services.Acc2Voucher"/>
		    </Label>
		</Panel>

		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="PrepaidTransactionPanelStyle_1">
				<%@ include file="AB_Account_BreadCrumb_Step2.jsp"%>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Prepaid.Services.FromAccount"/>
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
	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="43%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Prepaid.Services.ListOfService"/>
                </Label>
                <Select id="UNO" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
                	<Option value="-1"><fmt:message key="Select.Select"/></Option>
                	<mba:forEach items="${ValueObject7}" var="services">
	                	<mba:set var="service"><mbaParams:value key="UNO"/></mba:set>
	                	<Option value="<mba:out value="${services.name}"/>"
	                		<mba:if test='${service eq services.name}'>
								selected="1"
							</mba:if>	
	    	            ><mba:out value="${services.name}"/></Option>
	        	    </mba:forEach>   
            	</Select>
			</Panel>
	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="56%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Prepaid.Services.Amount"/>
                </Label>
         		<Select id="AMT" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
                	<Option value="-1"><fmt:message key="Select.Select"/></Option>
                	<mba:forEach items="${ValueObject3}" var="amounts">
	                	<mba:set var="amount"><mbaParams:value key="AMT"/></mba:set>
	                	<Option value="<mba:out value="${amounts.name}"/>"
	                		<mba:if test='${amount eq amounts.name}'>
								selected="1"
							</mba:if>	
	    	            ><mba:out value="${amounts.name}"/></Option>
	        	    </mba:forEach>   
            	</Select>
            </Panel>
					
           <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
		   		<Button value="Continue" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="34%" styleClass="Button_all" valign="middle" width="18%" type="submit">
					<fmt:message key="Button.Continue"/>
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
