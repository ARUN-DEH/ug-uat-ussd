<%@ include file="CommonInclude.jsp" %>
<Android_UserHomeTabPagePWD>    
 <tTabTemplates>removetTab</tTabTemplates>
 
	<FinacleHeader>
		  <Type>Custom</Type>
		  <DataTypeName>CustomLogout</DataTypeName>
		  <Data>
			  	<ButtonText>Back</ButtonText>
				<Required>N</Required>
				<Style>FBheadlogout</Style>
				
				<ButtonText>Logout</ButtonText>
				<Required>Y</Required>
				<Style>FBheadlogout</Style>
				<LoginPage>Android_LogOut</LoginPage>
				<LogoImage>fbfinacleogo</LogoImage>
			</Data>
	</FinacleHeader>
	<Templates iPhoneThick="tTab" iPhone="tTab" HighEndAjax="tTab"
			BB="tTab" HighEnd="tTab" Medium="tRss" CHTML6="tRss" Rest="tRss" J2ME="tTab"
			WML="tLink" />
		<Menu>
			<Type>Template</Type>
			<Style>FBretailTabstyle</Style>
			<defaultHighlight>HomePage</defaultHighlight>
            <MenuList>
			  <row>
				<HomePage>
					<URL>Android_DashboardPageUSERPWD</URL>
					<Content>Home</Content>
					<TemplateImages tTab_On_Icon='home_selected_icon.png'
							tTab_Off_Icon='home_normal_icon.png' />
				 </HomePage> 
				
				<mba:menuAccess menuid="ROACT,COACT,RDACT,CDACT,RLACT,CLACT,RCCARD,CCCARD">
				<AccountsPage>
					<URL>Android_AccountHome</URL>
					<Content>Accounts</Content>
					<TemplateImages tTab_On_Icon='accounts_selected_icon.png'
							tTab_Off_Icon='accounts_normal_icon.png' />
				</AccountsPage>
				</mba:menuAccess>
				</row>
				  <row>
				
				<mba:menuAccess menuid="CINFT,RINFT">
				<TransfersPage>
					<URL>Android_TransactionMenu</URL>
					<Content>Transfers</Content>
					<TemplateImages tTab_On_Icon='transfers_selected_icon.png'
							tTab_Off_Icon='transfers_normal_icon.png' />
				</TransfersPage>
				</mba:menuAccess>
				
				<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">
				<BillsPage>
					<URL>Android_PaymentMenu</URL>
					<Content>Payments</Content>
					<TemplateImages tTab_On_Icon='bills_selected_icon.png'
							tTab_Off_Icon='bills_normal_icon.png' />
				</BillsPage>
				</mba:menuAccess>
                 </row>
                   <row>
				  <mba:menuAccess menuid="RSREQ,CSREQ">
                  		<RequestPage>
					<URL>Android_ServiceRqs</URL>
					<Content>Requests</Content>
					<TemplateImages tTab_On_Icon='request_selected_icon.png'
							tTab_Off_Icon='request_normal_icon.png' />
				</RequestPage>
				</mba:menuAccess>
				
				<MorePage>
					<URL>Android_MorePageUserPwd</URL>
					<Content>More</Content>
					<TemplateImages tTab_On_Icon='more_selected_icon.png'
							tTab_Off_Icon='more_normal_icon.png' />
				</MorePage>
			</row>
			
            </MenuList>
		</Menu>
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</Android_UserHomeTabPagePWD>