<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="lida" layout="vertical" styleSheet="AB_android_tablet_styles">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
	<%@ include file="AB_Header_MobileMoney.jsp"%>
	<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle_four_submenu_row1">
	   	<mba:menuAccess menuid="MP-CWALLET">
			<Panel bgColor="#E6E6E6" layout="Horizontal" styleClass="PanelStyle_four_submenu_row1_col1">
				<Button anchor="AB_MobileMoneyCW" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle7" type="button" value="account">
		        </Button>
			    <Label id="HeaderLabel112" styleClass="PanelLabel">
					<fmt:message key="Mobile.Money.Cash.Mobile.Wallet"/>
			    </Label>
			     <Label id="HeaderLabel112" styleClass="PanelLabel_1">
					<fmt:message key="Mobile.Money.Collect.Money.Wallet"/>
			     </Label>
			      <Image id="Headerimage1" imageSrc="mobmon_cash_to_mob.png" styleClass="Panel_logo" umeenable="false" />
		</Panel>
		</mba:menuAccess>
		<mba:menuAccess menuid="MP-AWALLET">
		<Panel bgColor="#E6E6E6" layout="Horizontal" styleClass="PanelStyle_four_submenu_row1_col2">
						<Button anchor="AB_MobileMoneyAW" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle7" type="button" value="account">
		           		 </Button>
			            <Label id="HeaderLabel112" styleClass="PanelLabel">
							<fmt:message key="Mobile.Money.Account.Mobile.Wallet"/>
			            </Label>
			              <Label id="HeaderLabel112" styleClass="PanelLabel_1">
							<fmt:message key="Mobile.Money.Transfer.Account.Wallet"/>
			            </Label>
			             <Image id="Headerimage1" imageSrc="mobmon_acc_to_mob.png" styleClass="Panel_logo" umeenable="false" />
		</Panel>     
		</mba:menuAccess>
		
		  <mba:menuAccess menuid="MP-WALLETC"> 	
		<Panel bgColor="#E6E6E6" layout="Horizontal" styleClass="PanelStyle_four_submenu_row1_col3">
						<Button anchor="AB_MobileMoneyWC" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle7" type="button" value="account">
		           		 </Button>
			            <Label id="HeaderLabel112" styleClass="PanelLabel">
								<fmt:message key="Mobile.Money.Mobile.Wallet.Cash"/>
			            </Label>
			              <Label id="HeaderLabel112" styleClass="PanelLabel_1">
								<fmt:message key="Mobile.Money.Transfer.Wallet.Cash"/>
			            </Label>
			             <Image id="Headerimage1" imageSrc="mobmon_mob_to_cash.png" styleClass="Panel_logo" umeenable="false" />
		</Panel>
		</mba:menuAccess>
		
	</Panel>
	<Panel id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle_four_submenu_row2">
		<mba:menuAccess menuid="MP-WALLETA">
		<Panel bgColor="#E6E6E6" layout="Horizontal" styleClass="PanelStyle_four_submenu_row2_col1">
						<Button anchor="AB_MobileMoneyWA" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="BlockButtonStyle7" type="button" value="account">
		           		 </Button>
			            <Label id="HeaderLabel112" styleClass="PanelLabel">
								<fmt:message key="Mobile.Money.Mobile.Wallet.Account"/>

			            </Label>
			              <Label id="HeaderLabel112" styleClass="PanelLabel_1">
								<fmt:message key="Mobile.Money.Transfer.Wallet.Account"/>
			            </Label>
			             <Image id="Headerimage1" imageSrc="mobmon_mob_to_acc.png" styleClass="Panel_logo" umeenable="false" />
		</Panel>
		</mba:menuAccess>
	</Panel>
</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>	
</ViewContainer>
