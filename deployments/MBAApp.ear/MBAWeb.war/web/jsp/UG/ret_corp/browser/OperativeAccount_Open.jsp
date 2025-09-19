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
			<Content>Open Operative Account</Content>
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
		<mba:favorite/>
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
	
<line8>
		<Type>LineBreak</Type>
</line8>

	<Line>
		<Type>LineBreak</Type>
	</Line>


<ComboDate>
			<Type>Combo</Type>			
			<ComboList>
				<List>
				
				<PROCESS_DATE_DISPLAY>
				<Type>Display</Type>
				<Content>Date *</Content>
				<Style>BodytextCol1</Style>
				</PROCESS_DATE_DISPLAY>
				</List>
								
				<List>
				
				<PROCESS_DATE>
						<Type>Text</Type>		
						<Value> <mba:out name="FROM_DATE" object="cache" /></Value>		
						<Size>20</Size>		
						<Rqd>True</Rqd>
						<Style>BodytextCol2</Style>			
				</PROCESS_DATE>
					</List>
				</ComboList>
	</ComboDate>
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	
	<ComboUSERCHOSENAMOUNT>
			<Type>Combo</Type>			
			<ComboList>
				<List>

				<USERCHOSENAMOUNT_DISPLAY>
				<Type>Display</Type>
				<Content>Minimum Opening Amount *</Content>
				<Style>BodytextCol1</Style>
				</USERCHOSENAMOUNT_DISPLAY>
				</List>
				<List>
	
			
		
		</List>
		
		<List>
		
		<USERENTEREDAMOUNT>
		<Type>Number</Type>	
		<Size>10</Size>
		<Rqd>True</Rqd>
		<Style>BodytextCol2</Style>		
		</USERENTEREDAMOUNT>
		
		</List>
		</ComboList>
		</ComboUSERCHOSENAMOUNT>
	
	<Line30>
		<Type>LineBreak</Type>
	</Line30>
	
	<ComboUSERCHOSENCURRENCY>
			<Type>Combo</Type>			
			<ComboList>
				<List>

				<USERCHOSENCURRENCY_DISPLAY>
				<Type>Display</Type>
				<Content>Currency</Content>
				<Style>BodytextCol1</Style>
				</USERCHOSENCURRENCY_DISPLAY>
				</List>
				<List>
	
			<USERCHOSENCURRENCY>
			<Type>Options</Type>			
			<Style>BodytextCol2</Style>
		
			<Options>
			
					
				<mba:forEach items="${ValueObject5}" var="currency">
			<Option>

				<Content><mba:out value="${currency.description}" /></Content>
				<Value><mba:out value="${currency.description}" />|<mba:out value="${currency.code}"/></Value>

			</Option>

				</mba:forEach>
		</Options>
		</USERCHOSENCURRENCY>	
		
		</List>
		
		
		</ComboList>
		</ComboUSERCHOSENCURRENCY>
	
	<Line50>
		<Type>LineBreak</Type>
	</Line50>
	
	<ComboUSERCHOSENACCID>
			<Type>Combo</Type>			
			<ComboList>
				<List>

					<USERCHOSENACCID_DISPLAY>
					<Type>Display</Type>
					<Content>Account No. *</Content>
					<Style>BodytextCol1</Style>
					</USERCHOSENACCID_DISPLAY>
				
				</List>
				
				<List>
	
				<INITOR_ID>
						<Type>Options</Type>			
						
						<Style>BodytextCol2</Style>
						<Options>
								<mba:forEach items="${ValueObject1}" var="accounts">
								<Option>
										<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
										<Value><mba:out value="${accounts.accountNumber}"/></Value>
								</Option>
							</mba:forEach>
						</Options>
				</INITOR_ID>
		
		
		</List>
		</ComboList>
		</ComboUSERCHOSENACCID>
	
	<Line31>
		<Type>LineBreak</Type>
	</Line31>
	
	
	
	
	<ComboOPERATIVEBRANCH>
			<Type>Combo</Type>			
			<ComboList>
				<List>
					<OPERATIVEBRANCH_DISPLAY>
							<Type>Display</Type>
							<Content>Operative Branch</Content>
							<Style>BodytextCol1</Style>
					</OPERATIVEBRANCH_DISPLAY>	
				</List>
				
				<List>
			
					<OPERATIVEBRANCH>
							<Type>Options</Type>			
							
						<Options>													
								<mba:forEach items="${ValueObject7}" var="branch">				
							<Option>				
								<Content><mba:out value="${branch.branchName}" /></Content>
								<Value><mba:out value="${branch.branchName}" />|<mba:out value="${branch.branchId}"/></Value>				
							</Option>				
							</mba:forEach>
						</Options>
						<Style>BodytextCol2</Style>
					</OPERATIVEBRANCH>
	
				</List>
				</ComboList>
			</ComboOPERATIVEBRANCH>
	
	
<Line2>
		<Type>LineBreak</Type>
</Line2>	
		

	<PERSONAL_DETAILS_DISPLAY>
							<Type>Display</Type>
							<Content>Personal Details</Content>
							<Style>BodyText</Style>
	</PERSONAL_DETAILS_DISPLAY>	

<Line4>
		<Type>LineBreak</Type>
</Line4>	

<Line5>
		<Type>LineBreak</Type>
</Line5>

	<Combo5>
		<Type>Combo</Type>
		<ComboList>
			<List>
			
	<UserNameDisplay>
		<Type>Display</Type>
		<Content>Name *</Content>
		<Style>BodytextCol1</Style>
	</UserNameDisplay>
	</List>
	<List>
	<USERNAME>
		<Type>Text</Type>
		<Value><mba:out object="cache" name="USER_NAME"/></Value>				
		<Style>BodytextCol2</Style>
		<Rqd>True</Rqd>
		<Size>15</Size>	
	</USERNAME>

	</List>
	</ComboList>
	</Combo5>
	
	<Line20>
		<Type>LineBreak</Type>
	</Line20>
	
	<Combo13>
		<Type>Combo</Type>
		<ComboList>
			<List>
	
	<AddressDisplay>
		<Type>Display</Type>
		<Content>Address</Content>
		<Style>BodytextCol1</Style>
	</AddressDisplay>
	</List>
	<List>
	
	<ADDRESS>
	<Type>TextArea</Type>
	 <Value></Value>	
	 <TRows>5</TRows>
     <TCols>30</TCols>
     <Event name="maxlength" method="150"/>		
	<Style>BodytextCol2</Style>
	
	</ADDRESS>
	
	</List>
	</ComboList>
	</Combo13>
	
	<Line28>
		<Type>LineBreak</Type>
	</Line28>
	
	<Combo14>
		<Type>Combo</Type>
		<ComboList>
			<List>
			
	<CityDisplay>
		<Type>Display</Type>
		<Content>City</Content>
		<Style>BodytextCol1</Style>
	</CityDisplay>
	</List>
	<List>
	
	<CITY>
	<Type>Text</Type>
	<Value></Value>		
	<Size>20</Size>		
	<Style>BodytextCol2</Style>
	</CITY>
	
	</List>
	</ComboList>
	</Combo14>
	
	<Line29>
		<Type>LineBreak</Type>
	</Line29>
	
	<Combo15>
		<Type>Combo</Type>
		<ComboList>
			<List>
			
	<PostalCodeDisplay>
		<Type>Display</Type>
		<Content>Postal Code</Content>
		<Style>BodytextCol1</Style>
	</PostalCodeDisplay>
	</List>
	<List>
	
	<PINCODE>
	<Type>Text</Type>
	<Value></Value>	
	<Size>10</Size>			
	<Style>BodytextCol2</Style>
	</PINCODE>
	</List>
	</ComboList>
	</Combo15>
	
	<Line30>
		<Type>LineBreak</Type>
	</Line30>
	
	
	
		<Combo17>
		<Type>Combo</Type>
		<ComboList>
			<List>
	
	<CountryDisplay>
		<Type>Display</Type>
		<Content>Country *</Content>
		<Style>BodytextCol1</Style>
	</CountryDisplay>
	</List>
	
	<List>
	
	<COUNTRY>	
	<Type>Text</Type>
	<Value></Value>
	<Size>20</Size>		
	<Style>BodytextCol2</Style>	  
	<Rqd>True</Rqd> 				
	</COUNTRY>
	
	</List>
	</ComboList>
	</Combo17>
		
		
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
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</OperativeAccount_Open>