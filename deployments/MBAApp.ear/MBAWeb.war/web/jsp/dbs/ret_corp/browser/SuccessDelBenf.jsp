<%@ include file="CommonInclude.jsp" %>
<SuccessDelBenf>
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
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Delete Beneficiary</Content>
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
	
	<Header>
		<Type>Display</Type>
		<Content>
				<mba:out name="MESSAGE_DESCRIPTION" object="cache" />
			</Content>
	</Header>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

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
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<LoanAc>
		<Type>HyperlinkDisplay</Type>
		<Content>View Recurring Transactions</Content>
		<mba:url>ViewRecTxn</mba:url>
		<!-- <URL>ViewRecTxn</URL> -->
		<Style>TabStyle</Style>
	</LoanAc>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<LoanAc>
		<Type>HyperlinkDisplay</Type>
		<Content>View Complete Transactions</Content>
		<mba:url>ViewTxns</mba:url>
		<!-- <URL>ViewTxns</URL> -->
		<Style>TabStyle</Style>
	</LoanAc>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<LoanAc>
		<Type>HyperlinkDisplay</Type>
		<Content>View Incomplete Transactions</Content>
		<mba:url>ViewInCompTxns</mba:url>
		<!-- <URL>ViewInCompTxns</URL> -->
		<Style>TabStyle</Style>
	</LoanAc>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</SuccessDelBenf>