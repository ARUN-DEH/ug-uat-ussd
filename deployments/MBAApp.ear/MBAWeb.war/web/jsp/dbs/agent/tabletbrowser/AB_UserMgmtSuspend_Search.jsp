<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtSuspend_Search>	
		
	<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>		
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Suspend"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>  
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumb viewStyleBreadCrumb</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumbTableDiv viewStyleBreadCrumbTableDiv</Style>
	</SampleDivStart>
	<UserId_ViewUser>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<Label>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Registered.Users"/></Content>
					</Label>
				</List>
			</ComboList>
	</UserId_ViewUser>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>userMgmtViewSubHeader</Style>
	</SampleDivStart>	
	<Search>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Search"/></Content>
				</Label>
			</List>
		</ComboList>
	</Search>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1> 
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnMainDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv viewUserDoubleColumnDiv</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar viewUserDoubleTransactionBar</Style>
	</SampleDivStart>
			
		<UserId_ViewUser>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.UserID"/></Content>
					</UID_lbl>
					<UserId_Search>
						<Type>Text</Type>
						<Value><mbaParams:value key="UserId_Search"/></Value>
					</UserId_Search>
				</List>
			</ComboList>
		</UserId_ViewUser>
		
		<FirstName_Modify>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<FirstName_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.First.Name"/></Content>
					</FirstName_lbl>
					<FirstName_Search>
						<Type>Text</Type>
						<Value><mbaParams:value key="FirstName_Search"/></Value>
					</FirstName_Search>
				</List>
			</ComboList>
		</FirstName_Modify>
		
		<Status_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<Status_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Status"/></Content>
					</Status_lbl>
					<Status>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="statustype"><mbaParams:value key="Status"/></mba:set>
						<mba:forEach items="${ValueObject10}" var="status">
                			<Option>
                				<mba:if test="${statustype eq status.name}">
                					<Selected>1</Selected>
                				</mba:if>
								<Content><mba:out value="${status.description}"/></Content>
								<Value><mba:out value="${status.name}"/></Value>
							</Option>
                		 </mba:forEach>	
					</Options>
				</Status>
				</List>
			</ComboList>
		</Status_div> 
			<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv viewUserDoubleColumnDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar viewUserDoubleTransactionBar</Style>
	</SampleDivStart>
		<MobileNo_Modify>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<MobileNo_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Mobile.Number"/></Content>
					</MobileNo_lbl>
					<MobileNo_Search>
						<Type>Text</Type>
						<Value><mbaParams:value key="MobileNo_Search"/></Value>
					</MobileNo_Search>
				</List>
			</ComboList>
		</MobileNo_Modify>		
		
		<LastName_Modify>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<LastName_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Last.Name"/></Content>
					</LastName_lbl>
					<LastName_Search>
						<Type>Text</Type>
						<Value><mbaParams:value key="LastName_Search"/></Value>
					</LastName_Search>
				</List>
			</ComboList>
		</LastName_Modify>
		<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>clearBoth</Style>
	</SampleDivStart>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>	
	<ButtonPanel1>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Search"/></Value>
					<Style>continueButton</Style>
				</Continue>
			</List>
		</ComboList>
	</ButtonPanel1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumb viewStyleBreadCrumb</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumbTableDiv viewStyleBreadCrumbTableDiv</Style>
	</SampleDivStart>
	<UserId_ViewUser>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UserList>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Users.List"/></Content>
					</UserList>
				</List>
			</ComboList>
	</UserId_ViewUser>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>tableBar viewUserTableBar</Style>
	</SampleDivStart>
	<UsersDisplayTable border="0" cellspacing="0" cellpadding="8">
		<Type>Table</Type>
		<AccountsHeader>
			<Type>THeader</Type>
			<Column1>
				<acc1>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.UserID"/></Content>
					<Style>tableHeader</Style>
				</acc1>
			</Column1>
			<Column2>
				<acc2>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.First.Name"/></Content>
					<Style>tableHeader</Style>
				</acc2>
			</Column2>
			<Column3>
				<acc3>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Last.Name"/></Content>
					<Style>tableHeader</Style>
				</acc3>
			</Column3>
			<Column4>
				<acc4>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Mobile.Number"/></Content>
					<Style>tableHeader</Style>
				</acc4>
			</Column4>
			<Column5>
				<acc5>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Role"/></Content>
					<Style>tableHeader</Style>
				</acc5>
			</Column5>
		</AccountsHeader>
		
		
		<mba:forEach items="${ValueObject1}" var="users"  varStatus="status">
		<Accounts>
			<mba:if test="${status.count%2 ==0 }">
				<Style>tableRows</Style>
				</mba:if>
			<Column1>
				<userId>
					<Type>HyperlinkDisplay</Type>
					<Content><mba:out value="${users.userId}"/></Content>
					<mba:url>AB_Suspend_Name&amp;UserId=<mba:out value="${users.userId}"/></mba:url>
					
					<Style>tableRow</Style>
				</userId>
			</Column1>
			<Column2>
				<acc2>
					<Type>Display</Type>
					<Content><mba:out value="${users.firstName}"/></Content>
					<Style>tableRow</Style>
				</acc2>
			</Column2>
			<Column3>
				<acc3>
					<Type>Display</Type>
					<Content><mba:out value="${users.lastName}"/></Content>
					<Style>tableRow</Style>
				</acc3>
			</Column3>
			<Column4>
				<acc4>
					<Type>Display</Type>
					<Content><mba:out value="${users.mobile}"/></Content>
					<Style>tableRow</Style>
				</acc4>
			</Column4>
			<Column5>
				<acc5>
					<Type>Display</Type>
					<Content><mba:out value="${users.role}"/></Content>
					<Style>tableRow</Style>
				</acc5>
			</Column5>
		</Accounts>
		</mba:forEach>
	</UsersDisplayTable>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>		
	<ButtonPanel1>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<Style>continueButton</Style>
				</Cancel>
			</List>
		</ComboList>
	</ButtonPanel1>			
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_UserMgmtSuspend_Search>