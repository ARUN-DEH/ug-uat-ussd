<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentAccountSelection>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Heading>
					<Type>Display</Type>
					<Content>Account Selection</Content>
					<Style>headerText</Style>
				</Heading>
			</List>

			<mba:Help/>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<AccountsHeader>
		<Type>Display</Type>
		<Content>Please select the Accounts you want to register</Content>
		<Style>Bodytext</Style>
	</AccountsHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

 	<AccountsTable>
		<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>

		<AccountsTableHeader>
			<Type>THeader</Type>

			<Column1>
				<Style>counterPartyColumn1</Style>
				<!-- <cb>
					<Type>Display</Type>
					<Content>Select</Content>
				</cb>
				<SELECT_ALL>
					<Type>CheckBox</Type>
					<Options>
						<Option>
							<Content></Content>
							<Value></Value>
							<Checked>1</Checked>
						</Option>
					</Options>
				</SELECT_ALL> -->
				<Account_Selection_Chkbox_Header>
	                <Type>CheckBox</Type>
	                <DisplayStyle>C</DisplayStyle>
					<Options>
                    	<Option>
                       		<Value>all</Value>
                       		<Checked>0</Checked>
                       	</Option>
                  	</Options>
               	</Account_Selection_Chkbox_Header>
			</Column1>
	
			<Column2>
				<Style>counterPartyColumn2</Style>
				<AccountNo>
					<Type>Display</Type>
					<Content>Account No.</Content>
				</AccountNo>
			</Column2>
	
			<Column3>
				<Style>counterPartyColumn2</Style>
				<AccountType>
					<Type>Display</Type>
					<Content>Account Type</Content>
				</AccountType>
			</Column3>
	
			<Column4>
				<Style>counterPartyColumn2</Style>
				<Status>
					<Type>Display</Type>
					<Content>Status</Content>
				</Status>
			</Column4>
		</AccountsTableHeader>
			
		<mba:forEach items="${SELF_ENROLL_ACCOUNT_LIST}" var="accounts" varStatus="position">
			<mba:out value="${position.index}"/>
			<AccountsTableList>
				<Style>${position.index % 2 == 0 ? '': 'displayAlt'}</Style>
				<Column1>
					<Style>counterPartyColumn1</Style>
					<Account_Selection_Chkbox_Row>
						<Type>CheckBox</Type>
						<DisplayStyle>C</DisplayStyle>
						<Options>
							<Option>
		                       <Value><mba:out value="${accounts.accountNumber}"/></Value>
		                       <Checked>0</Checked>
							</Option>
						</Options>
					</Account_Selection_Chkbox_Row>
				</Column1>
						
				<Column2>
					<Style>counterPartyColumn2_bold</Style>
					<AccountNo>
						<Type>Display</Type>
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
					    <Value><mba:out value="${position.index}"/></Value>
					</AccountNo>
				</Column2>
			
				<Column3>
					<Style>counterPartyColumn2</Style>
					<AccountType>
						<Type>Display</Type>
						<Content><mba:out value="${accounts.accountType}" /></Content>
						<Value><mba:out value="${position.index}"/></Value>
					</AccountType>
				</Column3>
				
				<Column4>
					<Style>counterPartyColumn2</Style>
					<Status>
						<Type>Display</Type>
					    <Content><mba:out value="${accounts.statusAcc}"/></Content>
						<Value><mba:out value="${position.index}"/></Value>
					</Status>
				</Column4>
			</AccountsTableList>
		</mba:forEach>
	</AccountsTable>	
	
<%-- 	<AccountsTableHeader>
		<Combo>
			<Type>Combo</Type>
			<Style>AccSelectionTableHead</Style>
			<Comlolist>
				<List>
					<Account_Selection_Chkbox_Header>
		                <Type>CheckBox</Type>
		                <DisplayStyle>C</DisplayStyle>
						<Options>
	                    	<Option>
	                       		<Content></Content>
	                       		<Value>all</Value>
	                       		<Checked>0</Checked>
	                       	</Option>
	                  	</Options>
                    </Account_Selection_Chkbox_Header>
				</List>
				
				<List>
					<AccountNo>
						<Type>Display</Type>
						<Content>Account No.</Content>
						<Style>AccSelectionTableHeadRow</Style>
					</AccountNo>
				</List>

				<List>
					<AccountType>
						<Type>Display</Type>
						<Content>Account Type</Content>
						<Style>AccSelectionTableHeadRow</Style>
					</AccountType>
				</List>

				<List>
					<Status>
						<Type>Display</Type>
						<Content>Status</Content>
						<Style>AccSelectionTableHeadRow</Style>
					</Status>
				</List>
			</Comlolist>
		</Combo>
	</AccountsTableHeader>
	
	<mba:forEach items="${SELF_ENROLL_ACCOUNT_LIST}" var="accounts" varStatus="position">
		<mba:out value="${position.index}"/>
		<AccountsTable>
			<Combo>
				<Type>Combo</Type>
				<Style>${position.index % 2 == 0 ? '': 'displayAlt'}</Style>
				<Comlolist>
					<List>
						<Account_Selection_Chkbox_Row>
			                <Type>CheckBox</Type>
			                <DisplayStyle>C</DisplayStyle>
	                        <Options>
		                       <Option>
			                       <Content></Content>
			                       <Value><mba:out value="${accounts.accountNumber}"/></Value>
			                       <Checked>0</Checked>
		                       </Option>
	                        </Options>
                        </Account_Selection_Chkbox_Row>
					</List>

					<List>
						<AccountNo>
							<Type>Display</Type>
							<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
						    <Value><mba:out value="${position.index}"/></Value>
							<Style>AccSelectionRowText</Style>
						</AccountNo>
					</List>

					<List>
						<AccountType>
							<Type>Display</Type>
							<Content><mba:out value="${accounts.accountType}" /></Content>
							<Value><mba:out value="${position.index}"/></Value>
							<Style>AccSelectionRowText</Style>
						</AccountType>
					</List>

					<List>
						<Status>
							<Type>Display</Type>
						    <Content><mba:out value="${accounts.statusAcc}"/></Content>
							<Value><mba:out value="${position.index}"/></Value>
							<Style>AccSelectionRowText</Style>
						</Status>
					</List>
				</Comlolist>
			</Combo>
		</AccountsTable>
	</mba:forEach>
 --%>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<c:set var="SequiryQnsnMode" value="${requestScope['UI_CACHE_MANAGER'].cache['SECURITY_QUESTION_MODE']}" />
	<mba:choose>
        <mba:when test="${SequiryQnsnMode eq 'Y'}">
			<BtnSkipSecurityQuestions>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Skip</Value>
				<Style>selectButton</Style>
			</BtnSkipSecurityQuestions>
		
			<BtnContinueSecurityQuestions>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>selectButton</Style>
			</BtnContinueSecurityQuestions>
        </mba:when>
		<mba:otherwise>
			<BtnSkipSuccess>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Skip</Value>
				<Style>selectButton</Style>
			</BtnSkipSuccess>
		
			<BtnContinueSuccess>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>selectButton</Style>
			</BtnContinueSuccess>
	    </mba:otherwise>
    </mba:choose>	
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentAccountSelection</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentAccountSelection>
