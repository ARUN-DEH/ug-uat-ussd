<%@ include file="AB_IncludeImports.jsp"%>
<AB_Wallet_BreadCrumb_Step2>

<MCon_Ads name="ContextBasedAd_1" height="25" width="100"></MCon_Ads>

	<WALLET_BREADCRUMB_STEP2>
		<WALLET>
		<Type>Combo</Type>
		<Style></Style>
			<ComboList>
				<List>
					<step3num1>
						<Type>Display</Type>
						<Content><fmt:message key="TRANSACTION.DETAILS"/></Content>
						<Style>numberClass</Style>
					</step3num1>
					<line1step3>
						<Type>Display</Type>
						<Content>.</Content>
						<Style>lineClass</Style>			
					</line1step3>
					<step3num2>
						<Type>Display</Type>
						<Content><fmt:message key="CONFIRMATION"/></Content>
						<Style>numberClass</Style>
					</step3num2>
					<line2step3>
						<Type>Display</Type>
						<Content>.</Content>
						<Style>lineClass</Style>			
					</line2step3>
					<step3num3>
						<Type>Display</Type>
						<Content><fmt:message key="COMPLETION"/></Content>
						<Style>numberClass</Style>
					</step3num3>
				</List>
			</ComboList>
		</WALLET>
	</WALLET_BREADCRUMB_STEP2>
</AB_Wallet_BreadCrumb_Step2>