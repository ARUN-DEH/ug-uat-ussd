<%@ include file="CommonInclude.jsp" %>
<SubmitRs>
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
					<Style></Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Check status of requests</Content>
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

		</ComboList>
	</Combo1>

	<Line>
		<Type>LineBreak</Type>
	</Line>
<mba:forEach items="${ValueObject1}" var="servicerequest">

	<TEST>
		<StatusHeader>
			<s1>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Header>
							<Type>Display</Type>
							<Content>Ref. ID</Content>
							<Style>BodytextCol1</Style>
						</Header>
					</List>

					<List>
						<H>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.referenceId}"/></Content>
							<Style>BodytextCol2</Style>
						</H>
					</List>
				</ComboList>
			</s1>

			<s2>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Header>
							<Type>Display</Type>
							<Content>Request Description</Content>
							<Style>BodytextCol1</Style>
						</Header>
					</List>

					<List>
						<H>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.reqDesc}"/></Content>
							<Style>BodytextCol2</Style>
						</H>
					</List>
				</ComboList>
			</s2>

			<s3>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Header>
							<Type>Display</Type>
							<Content>Request Mode</Content>
							<Style>BodytextCol1</Style>
						</Header>
					</List>

					<List>
						<H>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.requestMode}"/></Content>
							<Style>BodytextCol2</Style>
						</H>
					</List>
				</ComboList>
			</s3>

			<s4>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Header>
							<Type>Display</Type>
							<Content>Request Date</Content>
							<Style>BodytextCol1</Style>
						</Header>
					</List>

					<List>
						<H>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.requestDate}"/></Content>
							<Style>BodytextCol2</Style>
						</H>
					</List>
				</ComboList>
			</s4>
			<s5>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Header>
							<Type>Display</Type>
							<Content>Enterer Name</Content>
							<Style>BodytextCol1</Style>
						</Header>
					</List>

					<List>
						<H>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.entererName}"/></Content>
							<Style>BodytextCol2</Style>
						</H>
					</List>
				</ComboList>
			</s5>
			<s6>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Header>
							<Type>Display</Type>
							<Content>Request Status</Content>
							<Style>BodytextCol1</Style>
						</Header>
					</List>

					<List>
						<H>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.requestStatus}"/></Content>
							<Style>BodytextCol2</Style>
						</H>
					</List>
				</ComboList>
			</s6>
			<LineBreak1>
				<Type>Line</Type>
				<Style>DBLine</Style>
			</LineBreak1>
		</StatusHeader>
	</TEST>

</mba:forEach>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam/>

</SubmitRs>