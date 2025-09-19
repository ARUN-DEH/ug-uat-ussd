<%@ include file="CommonInclude.jsp" %>
<DDBranchLookupresult>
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
					<Content>Branch Look Up</Content>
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
	      <Content>DDBranchLookupresult</Content>
	     </helpPage>
	
	<AccountsDisplayTable>
		<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<AccountsHeader>
			<Type>THeader</Type>
			<Column1>
				<db_acc2>
					<Type>Display</Type>
					<Content>Branch Code</Content>
					<Style>userNameStyle</Style>
				</db_acc2>
			</Column1>

			<Column2>
				<db_acc3>
					<Type>Display</Type>
					<Content>Branch Name</Content>
					<Style>userNameStyle</Style>
				</db_acc3>
			</Column2>
			<Column3>
				<db_acc3>
					<Type>Display</Type>
					<Content>City</Content>
					<Style>userNameStyle</Style>
				</db_acc3>
			</Column3>
		</AccountsHeader>
		
		
		<mba:forEach items="${ValueObject7}" var="records">
			<ACCOUNTS>
				<Column1>
					<BRANCH_ID>
						<Type>HyperlinkDisplay</Type>
						<Content><mba:out value="${records.branchId}"/></Content>
						<mba:url>DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}&amp;Lookuppage=Update</mba:url>
					</BRANCH_ID>
				</Column1>

				<Column2>
					<BRANCH_N>
						<Type>Display</Type>
						<Content><mba:out value="${records.branchName}"/></Content>
						<mba:url>DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}&amp;Lookuppage=Update</mba:url>
					</BRANCH_N>
				</Column2>
				<Column3>
					<CITY>
						<Type>Display</Type>
						<Content><mba:out value="${records.city}"/></Content>
						<mba:url>DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}&amp;Lookuppage=Update</mba:url>
					</CITY>
				</Column3>
				
			</ACCOUNTS>
			</mba:forEach>
				
	</AccountsDisplayTable>


	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>

</DDBranchLookupresult>