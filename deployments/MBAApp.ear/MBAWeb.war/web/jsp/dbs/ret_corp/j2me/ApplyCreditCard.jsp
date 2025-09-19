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
					<BtnValue>Back</BtnValue>
					<Value>Back</Value>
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
					<BtnValue>Logout</BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			 <mba:Help/>
			 <mba:favorite/>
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

		</ComboList>
	</Combo1>
      
        <Line>
		<Type>LineBreak</Type>
	</Line>

	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ApplyCreditCard</Content>
     </helpPage>
     
     <NAME>
			<Type>Text</Type>
			<Title>Name</Title>
			<Size><mba:out name="NAME_SIZE" object="cache" /></Size>
			<Rqd>True</Rqd>
						<Value><mba:if test="${cm.cache['NAME'] eq '' or cm.cache['NAME'] eq null}">
						${cm.cache['USER_NAME']}
						</mba:if></Value>
			<Style>BodyText</Style>
	</NAME>
     
	
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<MADDR>
			<Type>TextArea</Type>
			<Title>Mailing Address</Title>
					<TRows>4</TRows>
					<TCols>30</TCols>
			<Size>120</Size>
			<Rqd>True</Rqd>
			<Value><mba:out name="MADDR" object="cache" /></Value>
			<Style>BodyText</Style>
	</MADDR>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<DOB>
			<Type>Text</Type>
			<Title>Date of Birth</Title>
			<Size>20</Size>
			<Rqd>True</Rqd>
			<Value><mba:out name="FROM_DATE" object="cache" /></Value>
			<Style>BodytextCol2</Style>
	</DOB>
	<Disp>
		<Type>Display</Type>
		<Content><mba:out name="DATE_FORMAT" object="cache" /></Content>
		<Style>Bodytext</Style>
	</Disp>
	
	<line2>
			<Type>LineBreak</Type>
	</line2>
	

				<INCOME>
					<Type>Options</Type>
						<Title>Income per Month</Title>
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
				
	
	<line3>
			<Type>LineBreak</Type>
	</line3>
	

				<OCCUPATION>
					<Type>Options</Type>
						<Title>Occupation</Title>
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
				
	<line4>
			<Type>LineBreak</Type>
	</line4>
	

				<CARDTYPE>
					<Type>Options</Type>
						<Title>Type of Card</Title>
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
		
	
</ApplyCreditCard>