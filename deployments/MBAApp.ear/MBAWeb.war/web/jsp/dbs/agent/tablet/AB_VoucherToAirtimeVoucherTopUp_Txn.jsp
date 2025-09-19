<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_VoucherToAirtimeVoucherTopUp_Txn" layout="vertical" styleSheet="AB_android_tablet_styles">
    <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
	    <%@ include file="AB_Header_Vouchers.jsp"%>     
        <Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
	        <Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
		        <fmt:message key="Voucher.Vouchertopup"/>
		    </Label>
		</Panel>

        <Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
            <Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="TransactionPanelStyle_5">
                <%@ include file="AB_Cash_BreadCrumb_Step1.jsp"%>
            </Panel>
            
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="27%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				    <fmt:message key="VoucherToAirtimeVoucherTopUp.ReceiverName"/>
                </Label>
                <Input id="ReceiverName" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="160" name="input" placeholder="" type="text" width="23%" />
            </Panel>
            
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="36%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
                    <fmt:message key="VoucherToAirtimeVoucherTopUp.ReceiverID"/>
                </Label>
                <Input id="ReceiverID" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="25" name="input" placeholder="" type="text" width="23%" />
            </Panel>
            
		    <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="45%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
                    <fmt:message key="VoucherToAirtimeVoucherTopUp.ReceiverMobileNumber"/>
                </Label>
                <Input id="ReceiverMobileNumber" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="10" name="input" placeholder="" type="text" width="23%" />
            </Panel>

		    <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="54%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
				    <fmt:message key="VoucherToAirtimeVoucherTopUp.MNOType"/>
                </Label>
                <Select id="MNOType" fontSize="15" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
            		<Option value="-1"><fmt:message key="Select.Select"/></Option>
	               	<mba:forEach items="${ValueObject7}" var="mno">
	               		<mba:set var="mnoType"><mbaParams:value key="MNOType"/></mba:set>
	                  	<Option value="<mba:out value="${mno.name}"/>"
	                	 	<mba:if test='${mnoType eq mno.id}'>
								selected="1"
							</mba:if>
						><mba:out value="${mno.name}"/></Option>	
	                </mba:forEach>	
                </Select>
		    </Panel>
		    <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="63%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
                    <fmt:message key="VoucherToAirtimeVoucherTopUp.AirtimeValue"/>
                </Label>
                <Select id="AirtimeValue" fontSize="15" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
            		<Option value="-1"><fmt:message key="Select.Select"/></Option>
	               	<mba:forEach items="${ValueObject3}" var="value">
	               		<mba:set var="airtimeValue"><mbaParams:value key="AirtimeValue"/></mba:set>
	                  	<Option value="<mba:out value="${value.name}"/>"
	                	 	<mba:if test='${airtimeValue eq value.id}'>
								selected="1"
							</mba:if>
						><mba:out value="${value.name}"/></Option>	
	                </mba:forEach>	
                </Select>
            </Panel>
            
            <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="72%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
                    <fmt:message key="VoucherToAirtimeVoucherTopUp.MobileNumber"/>
                </Label>
                <Input id="MobileNumber" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="10" name="input" placeholder="" type="text" width="23%" />
            </Panel>
		
            <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="81%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
                    <fmt:message key="VoucherToAirtimeVoucherTopUp.VoucherCode"/>
                </Label>
                <Input id="VoucherCode" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="15" name="input" placeholder="" type="text" width="23%" />
            </Panel>

            <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
			     <Button value="Continue" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="34%" styleClass="Button_all" valign="middle" width="18%" type="submit">
                     <fmt:message key="Button.Continue"/>
                 </Button>
            </Panel>
	    </Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>	
</ViewContainer>