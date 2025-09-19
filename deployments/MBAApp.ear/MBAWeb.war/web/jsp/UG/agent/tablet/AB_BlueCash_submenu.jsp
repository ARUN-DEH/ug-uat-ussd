<%@ include file="AB_IncludeImports.jsp"%>
<AB_BlueCash_submenu>
		<mba:set var="title"><fmt:message key='HomePage.Vouchers'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsRowSubMenu</Style>
	</SampleDivStart>
	
	<mba:menuAccess menuid="VI-C3">	
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<CashtoVoucher>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<CashtoVoucherButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_BlueCash_CashToVoucher</mba:url>
					<Content><fmt:message key="Voucher.CashToVoucher"/></Content>
					<Style>c2vSubMenuStyle</Style>
				</CashtoVoucherButton>
			</List>
			<List>
				<CashtoVoucherText2>
					<Type>Display</Type>
					<Content><fmt:message key="Voucher.CashToVoucher.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashtoVoucherText2>
			</List>
		</ComboList>
	</CashtoVoucher>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="VI-A3">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>	
	<AccounttoVoucher>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccounttoVoucherButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_BlueCash_Account2Voucher</mba:url>
					<Content><fmt:message key="Voucher.AccountToVoucher"/></Content>
					<Style>a2vSubMenuStyle</Style>
				</AccounttoVoucherButton>
			</List>
			<List>
				<AccounttoVoucherText2>
					<Type>Display</Type>
					<Content><fmt:message key="Voucher.AccountToVoucher.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccounttoVoucherText2>
			</List>
		</ComboList>
	</AccounttoVoucher>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="VR-VC">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>  
	<VouchertoCash>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<VouchertoCashButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_BlueCash_VoucherToCash</mba:url>
					<Content>Voucher to Cash</Content>
					<Style>v2cSubMenuStyle</Style>
				</VouchertoCashButton>
			</List>
			<List>
				<VouchertoCashText2>
					<Type>Display</Type>
					<Content>Redemption of voucher to Cash</Content>
					<Style>Type1Text2</Style>
				</VouchertoCashText2>
			</List>
		</ComboList>
	</VouchertoCash>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="VR-VA">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>	
	<VouchertoAccount>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<VouchertoAccountButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_BlueCash_VoucherToAccount</mba:url>
					<Content>Voucher to Account</Content>
					<Style>v2aSubMenuStyle</Style>
				</VouchertoAccountButton>
			</List>
			<List>
				<VouchertoAccountText2>
					<Type>Display</Type>
					<Content>Redemption of voucher to Account</Content>
					<Style>Type1Text2</Style>
				</VouchertoAccountText2>
			</List>
		</ComboList>
	</VouchertoAccount>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	<SubmenuRow>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</SubmenuRow>
	
	
<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_BlueCash_submenu>
