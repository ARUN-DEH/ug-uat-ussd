<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<LinkCreditCard>
	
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
					<Content>Link Credit Card</Content>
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
      
      
        <Line>
		<Type>LineBreak</Type>
	</Line>
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>LinkCreditCard</Content>
     </helpPage>

	<Combo2>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Card No.*</Content>
						<Style>BodytextCol3</Style>
					</Text>
				</List>
				<List>
					<CARDNO>
						<Type>Number</Type>
						<Title></Title>
						<Size><mba:out name="CARDNO_SIZE" object="cache" /></Size>
						<Rqd>True</Rqd>
						<Value></Value>
						<Style>BodytextCol2</Style>
					</CARDNO>
				</List>
			</ComboList>
	</Combo2>

	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo3>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Mailing Address*</Content>
						<Style>BodytextCol3</Style>
					</Text>
				</List>
				<List>
					<MADDR>
					<Type>TextArea</Type>
					<Title></Title>
					<TRows>4</TRows>
					<TCols>30</TCols>
					<Value></Value>
					<Rqd>True</Rqd>
					<Event name="maxlength" method="120"/>
					<Style>BodytextCol2</Style>
					</MADDR>
				</List>
			</ComboList>
	</Combo3>
	
	<line2>
			<Type>LineBreak</Type>
	</line2>
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Confirm</BtnValue>
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
	
</LinkCreditCard>