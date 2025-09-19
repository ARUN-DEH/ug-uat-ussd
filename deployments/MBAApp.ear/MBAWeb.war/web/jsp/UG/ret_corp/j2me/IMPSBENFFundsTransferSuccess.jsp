<%@ include file="CommonInclude.jsp" %>
<IMPSBENFFundsTransferSuccess>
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
					<Content>IMPS Beneficiary Transfer</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<List>
										<LogOut>
															<Type>Button</Type>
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
	
	<mba:choose>
<mba:when test="${EB_MESSAGE eq 'null' or EB_MESSAGE eq null }">
	
	<Header>
		<Type>Display</Type>
		<Content>
				Your Transaction is successful.
			</Content>
	</Header>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<Combo1>
						<Type>Combo</Type>
						<Style>combo1Style_Act</Style>
						<ComboList>
							<List>
								<xxxx>
									<Display>
										<Type>Display</Type>
										<Content>Retrieval Reference No</Content>
										<Style>Display_Act2</Style>
									</Display>
								</xxxx>
							</List>
							<List>
								<xxxx>
									<Display>
										<Type>Display</Type>
										<Content><mba:out name="IMPS_REF_NO" object="cache" /></Content>
										<Style>Display_Act2</Style>
									</Display>
								</xxxx>
							</List>
						</ComboList>
				</Combo1>
				
				</mba:when>
			
			<mba:otherwise>
				<Display>
					<Type>CenterDisplay</Type>
					<Content>${EB_MESSAGE}</Content>
					<Style>FBretDisp1_new</Style>
				</Display>
			</mba:otherwise>
			
			</mba:choose>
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
	<LoanAc>
		<Type>HyperlinkDisplay</Type>
		<Content>IMPS</Content>
		<mba:url>IMPSMenu</mba:url>
		<Style>TabStyle</Style>
	</LoanAc>
	
	<helpPage>
			<Type>HiddenDisplay</Type>
			<Content>IMPSBENFFundsTransferSuccess</Content>
		</helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</IMPSBENFFundsTransferSuccess>