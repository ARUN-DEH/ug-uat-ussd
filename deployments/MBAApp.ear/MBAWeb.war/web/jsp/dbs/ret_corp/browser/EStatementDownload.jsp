<%@ include file="CommonInclude.jsp" %>
<EStatementDownload>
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

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<BackBtn>
					<Type>Button</Type>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</BackBtn>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>EStatement download</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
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
			
	<Line2>
		<Type>LineBreak</Type>
	</Line2>

	<AccountsDisplayTable border="1">
		<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<AccountsHeader>
			<Type>THeader</Type>
			<Style>BodyText</Style>
			<Column1>
			
				<acc1>
					<Type>Display</Type>
					<Content>Statement Name</Content>
					 
				</acc1>
			</Column1>
			<Column2>
			
				<acc2>
					<Type>Display</Type>
					<Content>From Date</Content>
					
				</acc2>
			</Column2>
			<Column3>
			
				<acc2>
					<Type>Display</Type>
				<Content>To Date</Content>
				
				</acc2>
			</Column3>

		</AccountsHeader>
		
	<mba:forEach items="${ValueObject4}" var="eStatements" varStatus="position">
		<AccountsHeader>
		
				
				<Column1>
				 
				<REFR_ID>
				
				<Type>HyperlinkDisplay</Type>
				
			<Content><mba:out value="${eStatements.fileName}" /></Content>
				<mba:url>EStatementDownloadSuccess&amp;fileObjectID=<mba:out value="${eStatements.objectId}" />&amp;File_Name=<mba:out value="${position.index}" /></mba:url>
				<!--<mba:url>http://10.95.100.39:9080/MBAWeb/CMSDOC;jsessionid=${SESSION_KEY}?CMS_DOC_NAME=PDF_DATA</mba:url>-->
			</REFR_ID>
			<Style>BodyText</Style>
				</Column1>
				<Column2>
				
				<acc2>
				
				<Type>Display</Type>
				<Content><mba:out value="${eStatements.stmtFromDate}" /></Content>
				</acc2>
				<Style>BodyText</Style>
				</Column2>
				
				<Column3>
				 
				<acc2>
				
				<Type>Display</Type>
				<Content><mba:out value="${eStatements.stmtToDate}" /></Content>
				</acc2>
				<Style>BodyText</Style>
				</Column3>
				
			
		</AccountsHeader>
		</mba:forEach>
	</AccountsDisplayTable>


	<Line5>
		<Type>LineBreak</Type>
	</Line5>





	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>

   
</EStatementDownload>
