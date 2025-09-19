<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<ApplyCreditCard>
	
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
					<Content>Apply New Credit Card</Content>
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
      <Content>ApplyCreditCard</Content>
     </helpPage>

	<Combo2>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Name*</Content>
						<Style>BodytextCol3</Style>
					</Text>
				</List>
				<List>
					<NAME>
						<Type>Text</Type>
						<Title></Title>
						<Size><mba:out name="NAME_SIZE" object="cache" /></Size>
						<Rqd>True</Rqd>
						<Value><mba:if test="${cm.cache['NAME'] eq '' or cm.cache['NAME'] eq null}">
						${cm.cache['USER_NAME']}
						</mba:if></Value>
						<Style>BodytextCol2</Style>
					</NAME>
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
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	
	<Combo4>
				<Type>Combo</Type>			
				<ComboList>
					<List>
						<Text>
							<Type>Display</Type>
							<Content>Date of Birth*</Content>
							<Style>BodytextCol3</Style>
						</Text>
					</List>
					<List>
						<DOB>
							<Type>Text</Type>
							<Title></Title>
							<Size><mba:out name="DOB_SIZE" object="cache" /></Size>
							<Rqd>True</Rqd>
							<Value><mba:out name="FROM_DATE" object="cache" /></Value>
							<Style>BodytextCol2</Style>
						</DOB>
					</List>				
					</ComboList>
	</Combo4>
	<Disp>
		<Type>Display</Type>
		<Content><mba:out name="DATE_FORMAT" object="cache" /></Content>
		<Style>Bodytext</Style>
	</Disp>
	
	
	<line2>
			<Type>LineBreak</Type>
	</line2>
	
	<Combo5>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Income per Month</Content>
						<Style>BodytextCol3</Style>
					</Text>
				</List>
				<List>
				<INCOME>
					<Type>Options</Type>
						<Title></Title>
						<Style>BodyText</Style>
						<Rqd></Rqd>
							
							<Options>
								<mba:forEach items="${ValueObject5}" var="income">
									<Option>
									<Content><mba:out value="${income.description}" /></Content> 
									<Value><mba:out value="${income.description}" />|<mba:out value="${income.code}" /></Value>
									</Option>
								</mba:forEach>
							</Options>
				</INCOME>
				</List>
			</ComboList>
	</Combo5>
	
	<line3>
			<Type>LineBreak</Type>
	</line3>
	
	<Combo6>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Occupation</Content>
						<Style>BodytextCol3</Style>
					</Text>
				</List>
				<List>
				<OCCUPATION>
					<Type>Options</Type>
						<Title></Title>
						<Style>BodyText</Style>
						<Rqd></Rqd>
						<Options>
								<mba:forEach items="${ValueObject6}" var="occup">
									<Option>
									<Content><mba:out value="${occup.description}" /></Content> 
									<Value><mba:out value="${occup.description}" />|<mba:out value="${occup.code}" /></Value>
									</Option>
								</mba:forEach>
						</Options>
				</OCCUPATION>
				</List>
			</ComboList>
	</Combo6>
	
	<line4>
			<Type>LineBreak</Type>
	</line4>
	
	<Combo7>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Type of Card</Content>
						<Style>BodytextCol3</Style>
					</Text>
				</List>
				<List>
				<CARDTYPE>
					<Type>Options</Type>
						<Title></Title>
						<Style>BodyText</Style>
						<Rqd></Rqd>
						<Options>
								<mba:forEach items="${ValueObject7}" var="ctype">
									<Option>
									<Content><mba:out value="${ctype.description}" /></Content> 
									<Value><mba:out value="${ctype.description}" />| <mba:out value="${ctype.code}" /></Value>
									</Option>
								</mba:forEach>
								
						</Options>
				</CARDTYPE>
				</List>
			</ComboList>
	</Combo7>
	
	<line5>
			<Type>LineBreak</Type>
	</line5>
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Confirm</BtnValue>
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
	
</ApplyCreditCard>