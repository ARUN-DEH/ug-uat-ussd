	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>searchPanel</Style>
	</SampleDivStart>		

	<UserID>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UID_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.UserID"/></Content>
					<Style>labelText</Style>
				</UID_lbl>
				<UID_txt>
					<Type>Text</Type>
					<Style>labelField</Style>
				</UID_txt>
			</List>
		</ComboList>
	</UserID>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<FirstName>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<FirstName_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.First.Name"/></Content>
					<Style>labelText</Style>
				</FirstName_lbl>
				<FirstName>
					<Type>Text</Type>
					<Style>labelField</Style>
				</FirstName>
			</List>
		</ComboList>
	</FirstName>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>searchPanel</Style>
	</SampleDivStart>
	
	<MobileNo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<MobileNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Mobile.Number"/></Content>
					<Style>labelText</Style>
				</MobileNo_lbl>
				<MobileNo>
					<Type>Text</Type>
					<Style>labelField</Style>
				</MobileNo>
			</List>
		</ComboList>
	</MobileNo>		
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<LastName>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<LastName_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Last.Name"/></Content>
					<Style>labelText</Style>
				</LastName_lbl>
				<LastName>
					<Type>Text</Type>
					<Style>labelField</Style>
				</LastName>
			</List>
		</ComboList>
	</LastName>
	
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	
	
	<ButtonPanel1>
		<Type>Combo</Type>
		<Style>buttonBar</Style>
		<ComboList>
			<List>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Search"/></Value>
					<Style>AB_selectButton</Style>
				</Continue>
			</List>
		</ComboList>
	</ButtonPanel1>
	
	<UserList>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Users.List"/></Content>
		<Style>searchSubHeader</Style>
	</UserList>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>userListPanel</Style>
	</SampleDivStart>
	
	<UsersDisplayTable border="1">
		<Type>Table</Type>
		<UsersHeader>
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
		</UsersHeader>
		
		
		<mba:forEach items="${ValueObject1}" var="users">
			<Users>
				<Column1>
					<userId>
						<Type>HyperlinkDisplay</Type>
						<Content><mba:out value="${users.userId}"/></Content>
						<mba:url>AB_UnLock_Name&amp;UserId=<mba:out value="${users.userId}"/></mba:url>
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
			</Users>
		</mba:forEach>
	</UsersDisplayTable>
			
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	
		
	<ButtonPanel1>
		<Type>Combo</Type>
		<Style>buttonBar</Style>
		<ComboList>
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<Style>AB_selectButton</Style>
				</Cancel>
			</List>
		</ComboList>
	</ButtonPanel1>