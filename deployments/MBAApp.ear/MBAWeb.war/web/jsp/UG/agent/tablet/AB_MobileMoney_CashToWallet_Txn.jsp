<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_MobileMoney_CashToWallet_Txn" layout="vertical" styleSheet="test">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_MobileMoney.jsp"%>
		<Panel  layout="Horizontal"  styleClass="SubHeaderPanelStyle1111" >
			<Label id="HeaderLabel112" left="1%" valign="middle" fontSize="18"  fontColor="#2A4756" >
				<fmt:message key="Mobile.Money.Cash.Mobile.Wallet"/>
	    	</Label>
		</Panel>
		
		<Panel id="LoginPanel"  layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle" halign="center"  >
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="MobileMoneyTransactionPanelStyle_1">
            	<%@ include file="AB_Cash_BreadCrumb_Step1.jsp"%>
			</Panel>
			
			<Panel  layout="Horizontal" width="100%" halign="center" left="2%" height="10%" top="29%"  >
				<Label id="WalletName" fontColor="#FFFFFF" fontSize="17" fontStyle="normal" left="20%" top="12%" valign="middle" >
					<fmt:message key="Mobile.Money.WalletName"/>
                </Label>
                <Select id="WalletName" name="selectbox" height="95%" valign="top" viewMode="picker"  left="55%" width="23%" placeholder="Select" fontSize="15">
	                <Option value="-1"><fmt:message key="Select.Select"/></Option>
    	            <mba:forEach items="${ValueObject7}" var="wname">
        	          	<mba:set var="walletName"><mbaParams:value key="WalletName"/></mba:set>
            	      	<Option value="<mba:out value="${wname.name}"/>" 
                	  		<mba:if test='${walletName eq wname.name}'>
                  				selected="1" 
                  			</mba:if>	
                  		><mba:out value="${wname.name}"/></Option>
                  	</mba:forEach>
                </Select>
			</Panel>
			
			<Panel layout="Horizontal" width="100%" left="2%" height="10%" halign="center" top="41%" >
				<Label id="WalletNumber" fontColor="#FFFFFF" fontSize="17" fontStyle="normal" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.WalletNumber"/>
	            </Label>
	            <Input id="WalletNumber" type="text" name="input" borderStyle="rounded" maxlength="7" placeholder="" autofocus="0" width="23%" left ="55%" fontSize="8" ></Input>
			</Panel>
			
			<Panel  layout="Horizontal" width="100%" left="2%" halign="center" height="10%" top="53%" >
				<Label id="Amount" fontColor="#FFFFFF" fontSize="17" fontStyle="normal" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.Amount"/>
                </Label>
                <Select id="AmountCC" name="selectbox" viewMode="picker" left="55%" width="12%" placeholder="Select" fontSize="15" valign="top">
                    <Option value="-1"><fmt:message key="Select.Select"/></Option>
		        	<mba:forEach items="${ValueObject4}" var="acc">
		           		<mba:set var="amountCC"><mbaParams:value key="AmountCC"/></mba:set>
		             		<Option value="<mba:out value="${acc.name}"/>"
		       	        		<mba:if test='${amountCC eq acc.name}'>
									selected="1" 
								</mba:if>
						><mba:out value="${acc.name}"/></Option>
					</mba:forEach>	
			      </Select>
                  <Input id ="Amount" type="text" name="input" borderStyle="rounded" maxlength="15" placeholder="" autofocus="0" width="11%" left ="67%" fontSize="15"></Input>
			</Panel>
			
			<Panel  layout="Horizontal" width="100%" left="2%" halign="center" height="10%" top="65%" >
				<Label id="HeaderLabel112" fontColor="#FFFFFF" fontSize="17" fontStyle="normal" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.DepositorName"/>
                </Label>
                <Input id="DepositorName" type="text" name="input" borderStyle="rounded" maxlength="7" placeholder="" autofocus="0" width="23%" left ="55%" fontSize="8" ></Input>
			</Panel>
			
			<Panel  layout="Horizontal" width="100%" left="2%" height="10%" halign="center" top="77%" >
				<Label id="HeaderLabel112" fontColor="#FFFFFF" fontSize="17" fontStyle="normal" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.DepositorMobileNumber"/>
                </Label>
                <Input id="DepositorMobileNo" type="text" name="input" borderStyle="rounded" placeholder="" autofocus="0" width="23%" left ="55%" fontSize="8" ></Input>
			</Panel>
			
           <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
            	<Button id="Continue_Button" valign="middle" type="submit" value="Continue" styleClass="Button_all" height="100%" width="20%" left="30%">
			       <fmt:message key="Button.Continue"/> 
                </Button>
                <Button id="Cancel_Button" valign="middle" type="submit" value="CancelRq" height="100%" width="20%" left="55%" styleClass="Button_all_cancel">
			    	<fmt:message key="Button.Cancel"/> 
                </Button>
          </Panel>
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>	
</ViewContainer>
