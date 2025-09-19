<%@ include file="CommonInclude.jsp" %>
<ListOfBillersRq>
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
					<Content>Manage Biller</Content>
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
				<mba:favorite/>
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
      <Content>ListOfBillersRq</Content>
     </helpPage>
     				  <Header>
						<Type>Display</Type>
						<Content>Search Billers</Content>
						<Style>Bodytext</Style>
					  </Header>
				<line7>
				<Type>LineBreak</Type>
				</line7>
						
					<BillerNickName>
						<Type>Text</Type>
						<Title>Biller Nick Name</Title>
						<Value/>
						<Size>25</Size>
						<Style>Bodytext</Style>
					</BillerNickName>
				<line7>
				<Type>LineBreak</Type>
			</line7>
								
					<SearchBillers>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<BtnValue>Search</BtnValue>
						<Value>Search</Value>
						<Style>selectButton</Style>
					</SearchBillers>
			
		<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CounterpartyDisplayTable>
		<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<BNF_TD_HEAD>
			<Type>THeader</Type>
			<Column1>
				<Style>counterPartyColumn1</Style>
				<BENF_ID>
					<Type>Display</Type>
					<Content></Content>
				</BENF_ID>
			</Column1>
			
			<Column2>
				<Style>counterPartyColumn2</Style>
				<BNFName>
					<Type>Display</Type>
					<Content>Nickname</Content>
				</BNFName>
			</Column2>
			
			<Column3>
				<Style>counterPartyColumn2</Style>
				<BNFName>
					<Type>Display</Type>
					<Content>Name</Content>
				</BNFName>
			</Column3>
		</BNF_TD_HEAD>
			
			<mba:forEach items="${ValueObject2}" var="regBillers" varStatus="position">
		
		<BILLERSLIST>
			   <Column1>
					<Style>counterPartyColumn1</Style>
					<BILL_ID>
				            <Type>RadioButton</Type>
							<DisplayStyle>C</DisplayStyle>
						<Options>
							<Option>
							<Value>${position.index}</Value> <!-- 1024 recon -->
							<!--  <Value>${regBillers.billerNickName}#${regBillers.billerName}#${regBillers.subscriptionId}#${regBillers.regBillerType}</Value> -->
							<Checked><mba:if test="${position.index==0}">1</mba:if></Checked>
							</Option>
						</Options>
					</BILL_ID>
				</Column1>
						
				<Column2>
					<Style>counterPartyColumn2</Style>
					<BNFName>
							<Type>Display</Type>
						    <Content><mba:out value="${regBillers.billerNickName}"/></Content>
				    </BNFName>
				</Column2>
				
				
				
				<Column3>
					<Style>counterPartyColumn2</Style>
					<BNFName>
					        <Type>Display</Type>
						    <Content><mba:out value="${regBillers.billerName}"/></Content>
					</BNFName>
				</Column3>
		</BILLERSLIST>
	
		     </mba:forEach>
		     
		</CounterpartyDisplayTable>	
		
		
		<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
	     			<ViewBillerRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>View</Value>
					<BtnValue>View</BtnValue>
	     			<Style>SelectButton</Style>
					</ViewBillerRq>
		   </List>
		   <List>
					<ContinueDeleteRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Delete</Value>
					<BtnValue>Delete</BtnValue>
	     			<Style>SelectButton</Style>
					</ContinueDeleteRq>
		  </List>
	    </ComboList>
   </ButtonCombo>
		
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</ListOfBillersRq>