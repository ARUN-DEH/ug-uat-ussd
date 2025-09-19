<%@ include file="CommonInclude.jsp" %>
<EStatementCriteria>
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
					<Content>EStatement download</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
					</List>
					<mba:favorite/>
					<mba:Help/>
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
			
			
	<line7>
		<Type>LineBreak</Type>
	</line7>
	<Page>
		<Combo1>
			<Type>Combo</Type>
			<Style>breadcrumbBar</Style>
			<ComboList>
				<List>
					<Step1>
						<Type>Display</Type>
						<Content>Step1</Content>
						<Style>breadcrumbActiveText</Style>
					</Step1>
				</List>
				<List>
					<Image1>
						<Type>Image</Type>
						<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
						<AltText>>></AltText>
						<Style>breadcrumbActiveText</Style>
					</Image1>
				</List>
				<List>
					<Step2>
						<Type>Display</Type>
						<Content>Step2</Content>
						<Style>breadcrumbText</Style>
					</Step2>
				</List>
				
			</ComboList>
		</Combo1>
	</Page>
	<line7>
		<Type>LineBreak</Type>
	</line7>

	<STMT_TYPE>
	<Type>Options</Type>
	<Rqd>True</Rqd>
	<Title>Statement Type </Title>
	<Style>Bodytext</Style>
	<Options>
	<Option>
	<Content>Select</Content>
	<Value>-1</Value>
	</Option>
	<mba:out name="STMT_TYPE" object="cache" /></Options>
	</STMT_TYPE>

	<line7>
		<Type>LineBreak</Type>
	</line7>

<DEBIT_ACCOUNT>
<Type>Options</Type>
<Rqd>True</Rqd>
<Title>Account Number </Title>
<Style>Bodytext</Style>
<Options>
<Option>
<Content>Select</Content>
<Value>-1</Value>
</Option>
<Option>
	<Content>ALL</Content>
	<Value>ALL</Value>
	</Option><mba:out name="ESTMT_ACCOUNT_ID" object="cache" /></Options>
</DEBIT_ACCOUNT>
	

	<line5>
		<Type>LineBreak</Type>
	</line5>

	

	<Line4>
		<Type>LineBreak</Type>
	</Line4>


	

	<Line4>
		<Type>LineBreak</Type>
	</Line4>

	

	<Line5>
		<Type>LineBreak</Type>
	</Line5>
<Header>
<Type>Display</Type>
<Content>Txn. Date </Content>
<Style>Bodytext</Style>
</Header><txnSrcFromDate>
<Type>Text</Type>
<Title>From Date</Title>
<Style>Bodytext</Style>
<Size>12</Size><Rqd>True</Rqd><Value><mba:out name="FROM_DATE" object="cache" /></Value></txnSrcFromDate><Header>
						<Type>Display</Type><Content><mba:out name="DATE_FORMAT" object="cache" /></Content><Style>Bodytext</Style></Header>
						<linebreak><Type>LineBreak</Type></linebreak><txnSrcToDate><Type>Text</Type>
						<Title>To Date</Title><Style>Bodytext</Style><Size>12</Size><Rqd>True</Rqd>
						<Value><mba:out name="TO_DATE" object="cache" /></Value></txnSrcToDate><Header><Type>Display</Type><Content><mba:out name="DATE_FORMAT" object="cache" /></Content>
						<Style>Bodytext</Style></Header>
	<eStatementSubmitRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Go</Value>
		<BtnValue>Go</BtnValue>
		<Style>selectButton</Style>
	</eStatementSubmitRq>

	<Line20>
		<Type>LineBreak</Type>
	</Line20>

	
	

	

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>

   
</EStatementCriteria>

