<%@ include file="CommonInclude.jsp" %>
<SearchPresentmentBillers>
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
					<Content>Search Billers</Content>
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
	      <Content>SearchPresentmentBillers</Content>
	     </helpPage>
	 <Line>
		<Type>LineBreak</Type>
	</Line>

	
	
 	<line7>
		<Type>LineBreak</Type>
	</line7>
	

	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Header>
		<Type>Display</Type>
		<Content>List of Billers</Content>
		<Style>Bodytext</Style>
	</Header>
	
	<line8>
		<Type>LineBreak</Type>
	</line8>
	
	<StdBillerDisplayTable>
	<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<BillerHeader>
		<Type>THeader</Type>
			<Column1>
				<Style>counterPartyColumn1</Style>
				<BILLERNAME>
					<Type>Display</Type>
					<Content></Content>
				</BILLERNAME>
			</Column1>
			
			<Column2>
				<STDBILLER_NAME>
					<Type>Display</Type>
					<Content>Biller Name</Content>
				</STDBILLER_NAME>
			</Column2>
			
			<Column3>
				<STDBILLER_TYPE>
					<Type>Display</Type>
					<Content>Biller Type</Content>
				</STDBILLER_TYPE>
			</Column3>
		 </BillerHeader>
		
		
		<mba:forEach items="${ValueObject4}" var="billers" varStatus="position">
		<TEST>
				<Column1>
					<Style>counterPartyColumn1</Style>
					<BILLER_NAME>
					<Type>RadioButton</Type>
							<DisplayStyle>C</DisplayStyle>
						<Options>
							<Option>
							<Value>${billers.name}#${billers.billerId}#${billers.type}#${billers.payeeFormat}</Value>
							<Checked><mba:if test="${position.index==0}">1</mba:if></Checked>
                            </Option>
						</Options>
						</BILLER_NAME>
				</Column1>
		
				<Column2>
					<Style>counterPartyColumn2</Style>
					<STDBILLER_NAME>
					<Type>Display</Type>
						         <Content><mba:out value="${billers.name}"/></Content>
						         </STDBILLER_NAME>
				</Column2>
				
				<Column3>
				<Style>counterPartyColumn2</Style>
					<STDBILLER_TYPE>
					<Type>Display</Type>
						<Content><mba:out value="${billers.billerDesc}"/></Content>
						</STDBILLER_TYPE>
				</Column3>
		
		</TEST>
		</mba:forEach>
		</StdBillerDisplayTable>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
		<BillerRegisterRq>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<BtnValue>Continue</BtnValue>
				<Value>Continue</Value>
				<Style>selectButton</Style>
		</BillerRegisterRq>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</SearchPresentmentBillers>		
		
		