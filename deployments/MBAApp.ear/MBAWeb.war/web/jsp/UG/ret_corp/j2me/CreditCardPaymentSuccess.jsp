<%@ include file="CommonInclude.jsp" %>
<CreditCardPaymentSuccess>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content>${CURRENTPROFILELABEL}</Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp>${USERALIASNAME}</CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>
	
				<List>
								<Step1>
									<Type>Display</Type>
									<Content>Credit Card Payment</Content>
									<Style>headerText</Style>
								</Step1>
								</List>
							
								<List>
								<LogOut>
									<Type>Button</Type>
									<BtnValue>Logout</BtnValue>
									<Value>Logout</Value>
									<ScaleFactor>.2</ScaleFactor>
									<Style>btnLogOut</Style>
									<DisplayType>Submit</DisplayType>
									<ValidationEnabled>False</ValidationEnabled>
								</LogOut>
				
							</List>
				
							<List>
								<__HOME__>
									<Type>Button</Type>
									<BtnValue>Home</BtnValue>
									<Value>Home</Value>
									<ScaleFactor>.2</ScaleFactor>
									<Style>btnHome</Style>
									<DisplayType>Submit</DisplayType>
									<ValidationEnabled>False</ValidationEnabled>
								</__HOME__>
			</List>
			

	<line7>
		<Type>LineBreak</Type>
	</line7>

	<Success>
		<Type>Display</Type>
		<Content>${EB_RESPONSE_MSG}</Content>
		<Style>Bodytext</Style>
	</Success>

	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>


	
	<message>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>		
	</message>
	
	<MENU_ID id="RINFT,CINFT">
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Transaction</Content>
		<Style>TabStyle</Style>
		<URL>TransactionUrlRq</URL>
	</MBMenuList>
	</MENU_ID>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<MENU_ID id="RMANCP,CMANCP,RVSTXN,CVSTXN,RVRTXN,CVRTXN,RVCTXN,CVCTXN,RVITXN,CVITXN">
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Transaction Support</Content>
		<Style>TabStyle</Style>
		<URL>TransactionSupUrlRq</URL>
	</MBMenuList>
	</MENU_ID>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>
	
	<MENU_ID id="RINPMT,CINPMT,RMANB,CMANB">
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Bills</Content>
		<Style>TabStyle</Style>
		<URL>BillsMainUrlRq</URL>
	</MBMenuList>
	</MENU_ID>


	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>

</CreditCardPaymentSuccess>