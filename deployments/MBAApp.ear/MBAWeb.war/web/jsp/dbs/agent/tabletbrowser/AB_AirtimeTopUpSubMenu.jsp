<%@ include file="AB_IncludeImports.jsp"%>
<AB_AirtimeTopUpSubMenu>
		<mba:set var="title"><fmt:message key='HomePage.Airtime.Top.Up'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsRowSubMenu</Style>
	</SampleDivStart>
	<mba:menuAccess menuid="PA-AMOB">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<AccounttoMobileDirect>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccounttoMobileDirectButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AirtimeAcc2MobDirectTopUp</mba:url>
					<Content><fmt:message key="Airtime.Acc2MobDirect"/></Content>
					<Style>airtimeA2MSubMenuStyle</Style>
				</AccounttoMobileDirectButton>
			</List>
			<List>
				<AccounttoMobileDirectText2>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.Acc2MobDirect.sub"/></Content>
					<Style>Type1Text2</Style>
				</AccounttoMobileDirectText2>
			</List>
		</ComboList>
	</AccounttoMobileDirect>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="PA-CMOB">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<CashtoMobileDirect>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<CashtoMobileDirectButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AirtimeCash2MobDirectTopUp</mba:url>
					<Content><fmt:message key="Airtime.Cash2MobDirect"/></Content>
					<Style>airtimeC2MSubMenuStyle</Style>
				</CashtoMobileDirectButton>
			</List>
			<List>
				<CashtoMobileDirectText2>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.Cash2MobDirect.sub"/></Content>
					<Style>Type1Text2</Style>
				</CashtoMobileDirectText2>
			</List>
		</ComboList>
	</CashtoMobileDirect>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="PA-AMOBVOU">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
		<AccounttoMobileVoucher>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccounttoMobileVoucherButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AirtimeAcc2MobVoucherTopUp</mba:url>
					<Content><fmt:message key="Airtime.Acc2MobVoucher"/></Content>
					<Style>airtimeA2MVSubMenuStyle</Style>
				</AccounttoMobileVoucherButton>
			</List>
			<List>
				<AccounttoMobileVoucherText2>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.Acc2MobVoucher.sub"/></Content>
					<Style>Type1Text2</Style>
				</AccounttoMobileVoucherText2>
			</List>
		</ComboList>
	</AccounttoMobileVoucher>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="PA-CMOBVOU">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<CashtoMobileVoucher>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<CashtoMobileVoucherButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AirtimeCash2MobVoucherTopUp</mba:url>
					<Content><fmt:message key="Airtime.Cash2MobVoucher"/></Content>
					<Style>airtimeC2MVSubMenuStyle</Style>
				</CashtoMobileVoucherButton>
			</List>
			<List>
				<CashtoMobileVoucherText2>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.Cash2MobVoucher.sub"/></Content>
					<Style>Type1Text2</Style>
				</CashtoMobileVoucherText2>
			</List>
		</ComboList>
		<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	</CashtoMobileVoucher>
	</mba:menuAccess>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_AirtimeTopUpSubMenu>
