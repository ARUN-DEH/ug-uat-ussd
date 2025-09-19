<%@ include file="AB_IncludeImports.jsp"%>
<AB_WalletManagement_WalBal>
	<mba:set var="title"><fmt:message key='HomePage.Wallet.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>		
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="WM.WalBal.Enquiry"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>  
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumb viewStyleBreadCrumb</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumbTableDiv viewStyleBreadCrumbTableDiv</Style>
	</SampleDivStart>

	<HeaderPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="WM.WalBal"/></Content>
				</Label>
			</List>
		</ComboList>
	</HeaderPanel>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
	
		<WalletOwnerCombo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<WalletOwnerCombo_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.Owner"/></Content>
					</WalletOwnerCombo_lbl>
					<WalletOwner>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject1.walletOwner}"/></Content>
					</WalletOwner>
				</List>
			</ComboList>
		</WalletOwnerCombo>
				
		<WalletIdCombo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<WalletIdCombo_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.Id" /></Content>
					</WalletIdCombo_lbl>
					<WalletId>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject1.walletId}"/> </Content>
					</WalletId>
				</List>
			</ComboList>
		</WalletIdCombo>
		
		<AvailableBalCombo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<AvailableBalCombo_lbl>
						<Type>Display</Type>
						<Content> <fmt:message key="Available.WalletBal" /></Content>
					</AvailableBalCombo_lbl>
					<AvailableBal>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject1.availableBalance}"/></Content>
					</AvailableBal>
				</List>
			</ComboList>
		</AvailableBalCombo>
		
		<DateTimeCombo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<DateTimeCombo_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="Date.Time"/></Content>
					</DateTimeCombo_lbl>
					<DateTime>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject1.date}"/> </Content>
					</DateTime>
				</List>
			</ComboList>
		</DateTimeCombo>
		<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>		
	<ButtonPanel>
		<Type>StructuredCombo</Type>
			<ComboList>
			<List>
				<Ok> 
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType> 
					<Value>Ok</Value> 
					<Style>continueButton</Style>
				</Ok> 
			</List>
		</ComboList>
	</ButtonPanel>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>	
	<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_WalletManagement_WalBal>