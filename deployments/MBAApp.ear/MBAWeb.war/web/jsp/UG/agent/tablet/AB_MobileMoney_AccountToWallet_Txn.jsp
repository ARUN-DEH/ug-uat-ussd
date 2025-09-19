<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_MobileMoney_AccountToWallet_Txn" layout="vertical" styleSheet="AB_android_tablet_styles">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_MobileMoney.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Mobile.Money.Account.Mobile.Wallet"/>
		    </Label>
		</Panel>
		
		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#CD5637" halign="center" id="LPanel" layout="Horizontal" styleClass="MobileMoneyTransactionPanelStyle_1">
				<%@ include file="AB_Account_BreadCrumb_Step2.jsp"%>
        	</Panel>
        	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="aw_selectaccount" left="20%" top="12%" valign="middle">
					<fmt:message key="Mobile.Money.Account.Wallet.SelectAccount"/>
                </Label>
                <Select id="SelectAccount" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
            		<Option value="-1"><fmt:message key="Select.Select"/></Option>
                  	<mba:forEach items="${ValueObject5}" var="selectacc">
                  		<mba:set var="selectAcc"><mbaParams:value key="SelectAccount"/></mba:set>
                  		<Option value="<mba:out value="${selectacc.acctNumber}"/>"
                  			<mba:if test='${selectAcc eq selectacc.acctNumber}'>
								selected="1"
							</mba:if>
                  		><mba:out value="${selectacc.acctNumber}"/></Option>
                  </mba:forEach>
                </Select>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="41%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="aw_amount" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.Amount"/>
                </Label>
                <Select id="AmountCC" fontSize="15" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="12%">
            		<Option value="-1"><fmt:message key="Select.Select"/></Option>
	               	<mba:forEach items="${ValueObject4}" var="acc">
	               		<mba:set var="amountCC"><mbaParams:value key="AmountCC"/></mba:set>
	                  	<Option value="<mba:out value="${acc.name}"/>"
	                	 	<mba:if test='${amountCC eq acc.id}'>
								selected="1"
							</mba:if>
						><mba:out value="${acc.name}"/></Option>	
	                </mba:forEach>	
                </Select>
                <Input id="Amount" autofocus="0" borderStyle="rounded" fontSize="15" left="67%" maxlength="15" name="input" placeholder="" type="text" width="11%" />
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="53%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="aw_walletname" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.WalletName"/>
                </Label>
                <Select id="WalletName" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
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
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="65%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="WalletNumber" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.WalletNumber"/>
                </Label>
              <Input id="WalletNumber" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="7" name="input" placeholder="" type="text" width="23%" />
    		</Panel>
    		
          	<Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
                 <Button id="Continue_Button" valign="middle" type="submit" value="Continue" styleClass="Button_all" height="100%" width="20%" left="30%"> 
                  	<fmt:message key="Button.Continue"/>
                  </Button>
                  <!-- <Button id="Cancel_Button" valign="middle" type="submit" value="CancelRq"  height="100%" width="20%" left="55%" styleClass="Button_all_cancel"> 
                  	<fmt:message key="Button.Cancel"/>
                  </Button>-->
          	</Panel>
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</ViewContainer>
