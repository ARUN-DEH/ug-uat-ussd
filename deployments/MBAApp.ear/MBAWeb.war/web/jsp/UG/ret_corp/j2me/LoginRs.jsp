<%@ include file="CommonInclude.jsp" %>

<LoginRs>

	<%@ include file="CommonHeader.jsp" %>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Main Menu</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>LOGOUT</Value>
					<BtnValue>LOGOUT</BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>

			<List>
				<dashBoard>
					<Type>Button</Type>
					<Value>DASHBOARD</Value>
					<BtnValue>DASHBOARD</BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnDashboard</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</dashBoard>
			</List>
			<mba:Help />
		</ComboList>
	</Combo1>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>


	<!-- <MAIN_MENU_TAB> <MBMenuList> <Type>HyperlinkDisplay</Type> <Content>%Tab%</Content> 
		<Style>MainMenuStyle</Style> <URL>%Link%</URL> </MBMenuList> </MAIN_MENU_TAB> --><!--Added an extra line break for thick client bug fix -->


	<MENU_ID id="ROACT,COACT,RDACT,CDACT,RLACT,CLACT,RCCARD,CCCARD">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Accounts</Content>
			<Style>MainMenuStyle</Style>
			<URL>AccountsUrlRq</URL>
		</MBMenuList>
	</MENU_ID>

	<MENU_ID id="RINPMT,CINPMT,RMANB,CMANB">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Bills</Content>
			<Style>MainMenuStyle</Style>
			<URL>BillsMainUrlRq</URL>
		</MBMenuList>
	</MENU_ID>

	<MENU_ID id="RINFT,CINFT">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Transaction</Content>
			<Style>MainMenuStyle</Style>
			<URL>TransactionUrlRq</URL>
		</MBMenuList>
	</MENU_ID>

	<MENU_ID
		id="RMANCP,CMANCP,RVSTXN,CVSTXN,RVRTXN,CVRTXN,RVCTXN,CVCTXN,RVITXN,CVITXN">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Transaction Support</Content>
			<Style>MainMenuStyle</Style>
			<URL>TransactionSupUrlRq</URL>
		</MBMenuList>
	</MENU_ID>
	<MENU_ID id="CAPPQ">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Approvals</Content>
			<Style>MainMenuStyle</Style>
			<URL>ApprovalMainMenuUrlRq</URL>
		</MBMenuList>
	</MENU_ID>

	<MENU_ID id="RSREQ,CSREQ">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Requests</Content>
			<Style>MainMenuStyle</Style>
			<URL>newRequestsUrlRq</URL>
		</MBMenuList>
	</MENU_ID>

	<MENU_ID id="RINQ,CINQ">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Self Auditing</Content>
			<Style>MainMenuStyle</Style>
			<URL>ActInqyUrlRq</URL>
		</MBMenuList>
	</MENU_ID>
	<MENU>
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Investments</Content>
			<Style>MainMenuStyle</Style>
			<URL>InvestmentUrlRq</URL>
		</MBMenuList>
	</MENU>

	<MENU_ID id="RCHG">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Value Added Services</Content>
			<Style>MainMenuStyle</Style>
			<URL>VASUrlRq</URL>
		</MBMenuList>
	</MENU_ID>

	<MENU_ID id="RCHG">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Personalize</Content>
			<Style>MainMenuStyle</Style>
			<URL>PersonalizeMenu</URL>
		</MBMenuList>
	</MENU_ID>


	<!-- ReferAFriend Changes Start -->
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Refer A Friend</Content>
		<Style>MainMenuStyle</Style>
		<URL>referafriend</URL>

	</MBMenuList>
	<!-- ReferAFriend Changes End -->
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>IMPS</Content>
		<Style>MainMenuStyle</Style>
		<URL>IMPSMenu</URL>
	</MBMenuList>

	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Mails</Content>
		<Style>MainMenuStyle</Style>
		<URL>Mails_Inbox</URL>
	</MBMenuList>

	<!-- SUMD -->
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Manage Activated Devices</Content>
		<Style>MainMenuStyle</Style>
		<URL>ManageDevices</URL>
	</MBMenuList>
	<!-- SUMD -->
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</LoginRs>