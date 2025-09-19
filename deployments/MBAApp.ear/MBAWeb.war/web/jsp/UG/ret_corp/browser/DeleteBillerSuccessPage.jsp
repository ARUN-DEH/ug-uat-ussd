<%@ include file="CommonInclude.jsp" %>
<DeleteBillerSuccessPage>

<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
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
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Image</Type>
					<ImgSrc>backg20x20.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Billers Details</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
      
	<Line>
		<Type>LineBreak</Type>
	</Line>

	<Display>
		<Type>Display</Type>
		<Content><mba:out name="MESSAGE_DESCRIPTION" object="cache"/></Content>
	</Display>
		
	<Line>
		<Type>LineBreak</Type>
	</Line>
		
		<Line1>
			<Type>LineBreak</Type>
	</Line1>

	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value>successLinkBar</Value>
	</SampleDivStart>
	<message>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>
	</message>
	<SampleDivEnd>
		<Type>DIVEnd</Type>
	</SampleDivEnd>

	<MENU_ID id="RINPMT,CINPMT,RMANB,CMANB">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Accounts</Content>
			<Style>TabStyle</Style>
			<mba:url>AccountsUrlRq</mba:url>
		</MBMenuList>
	</MENU_ID>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<MENU_ID id="RINFT,CINFT">
		<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content>Transaction</Content>
			<Style>TabStyle</Style>
			<mba:url>TransactionUrlRq</mba:url>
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
			<mba:url>TransactionSupUrlRq</mba:url>
		</MBMenuList>
	</MENU_ID>
	
					
			
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
</DeleteBillerSuccessPage>