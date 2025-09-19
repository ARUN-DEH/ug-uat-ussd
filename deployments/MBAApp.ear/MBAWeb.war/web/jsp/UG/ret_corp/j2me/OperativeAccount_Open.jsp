<%@ include file="CommonInclude.jsp" %>

<OperativeAccount_Open>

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
			<Content>Open Operative Account</Content>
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
	
<line8>
		<Type>LineBreak</Type>
</line8>

	<Line>
		<Type>LineBreak</Type>
	</Line>



				
				<PROCESS_DATE>
						<Type>Text</Type>
						<Title>Date</Title>		
						<Value><mba:out name="FROM_DATE" object="cache" /></Value>		
						<Size>20</Size>		
						<Rqd>True</Rqd>
						<Style>BodytextCol2</Style>			
				</PROCESS_DATE>
					
				
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	
	
		
		<USERENTEREDAMOUNT>
		<Type>Number</Type>	
		<Title>Minimum Opening Amount</Title>	
		<Size>10</Size>
		<Rqd>True</Rqd>
		<Style>DecimalField</Style>
		</USERENTEREDAMOUNT>
		
		
	
	<Line30>
		<Type>LineBreak</Type>
	</Line30>
	
	
	
			<USERCHOSENCURRENCY>
			<Type>Options</Type>			
			<Title>Currency</Title>
			<Style>BodyText</Style>
								
			<Options>
							
				<mba:forEach items="${ValueObject5}" var="currency">
			<Option>

				<Content><mba:out value="${currency.description}" /></Content>
				<Value><mba:out value="${currency.description}" />|<mba:out value="${currency.code}"/></Value>

			</Option>

				</mba:forEach>
		</Options>
		</USERCHOSENCURRENCY>	
		
	
	<Line50>
		<Type>LineBreak</Type>
	</Line50>
	
	
	
				<INITOR_ID>
						<Type>Options</Type>			
						<Title>Account No. *</Title>
						<Style>BodyText</Style>
						
						<Options>
																					
							<mba:forEach items="${ValueObject1}" var="accounts">
								<Option>
										<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
										<Value><mba:out value="${accounts.accountNumber}"/></Value>
								</Option>
							</mba:forEach>
						</Options>
				</INITOR_ID>
		
		
	
	<Line31>
		<Type>LineBreak</Type>
	</Line31>
	
			
					<OPERATIVEBRANCH>
							<Type>Options</Type>			
								<Title>Operative Branch</Title>
									<Style>BodyText</Style>
						<Options>
							
											
								<mba:forEach items="${ValueObject7}" var="branch">				
							<Option>				
								<Content><mba:out value="${branch.branchName}" /></Content>
								<Value><mba:out value="${branch.branchName}" />|<mba:out value="${branch.branchId}"/></Value>				
							</Option>				
								</mba:forEach>
						</Options>
					
					</OPERATIVEBRANCH>
	
	
	
	<Line2>
		<Type>LineBreak</Type>
</Line2>	
		

	<PERSONAL_DETAILS_DISPLAY>
							<Type>Display</Type>
							<Content>Personal Details</Content>
							<Style>BodyText</Style>
	</PERSONAL_DETAILS_DISPLAY>	

<Line5>
		<Type>LineBreak</Type>
</Line5>

	
	<USERNAME>
		<Type>Text</Type>
		<Title>Name</Title>
		<Value><mba:out object="cache" name="USER_NAME"/></Value>				
		<Style>BodyText</Style>
		<Rqd>True</Rqd>
		<Size>15</Size>	
	</USERNAME>
	
	<Line20>
		<Type>LineBreak</Type>
	</Line20>
	

	<ADDRESS>
	<Type>TextArea</Type>
	<Title>Address</Title>
	<Value></Value>			
	<Style>BodyText</Style>
	<TRows>5</TRows>
	<TCols>30</TCols>
	<Size>150</Size>
	</ADDRESS>
	
	<Line28>
		<Type>LineBreak</Type>
	</Line28>
	
		
	<CITY>
	<Type>Text</Type>
	<Title>City</Title>
	<Value></Value>				
	<Style>BodyText</Style>
	<Size>20</Size>	
	</CITY>
	
		
	<Line29>
		<Type>LineBreak</Type>
	</Line29>
	
	
	<PINCODE>
	<Type>Text</Type>
	<Title>Postal Code</Title>
	<Value></Value>				
	<Style>BodyText</Style>
	<Size>10</Size>
	</PINCODE>
	
	
	<Line30>
		<Type>LineBreak</Type>
	</Line30>	
	
	<COUNTRY>	
	<Type>Text</Type>
	<Title>Country</Title>
	<Value></Value>				
	<Style>BodyText</Style>	  
	<Size>20</Size>	
	<Rqd>True</Rqd> 				
	</COUNTRY>
	
		
		
	<Line40>
		<Type>LineBreak</Type>
	</Line40>
	
		<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>OperativeAccount_Open</Content>
     </helpPage>
					
	
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>		
		<BtnValue>Continue</BtnValue>
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>
	
	
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</OperativeAccount_Open>