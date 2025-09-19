<%@ include file="CommonInclude.jsp" %>

<OperativeAccountOpening_Confirm>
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
				<Content>Date</Content>
				<Style>BodytextCol1</Style>
				</PROCESS_DATE_DISPLAY>
				</List>
								
				<List>
				
				<PROCESS_DATE_P>
						<Type>Display</Type>		
						<Content><mba:out name="PROCESS_DATE" object="cache" /></Content>
						<Style>BodytextCol2</Style>
															
				</PROCESS_DATE_P>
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
				<Content>Minimum Opening Amount</Content>
				<Style>BodytextCol1</Style>
				</USERCHOSENAMOUNT_DISPLAY>
				</List>		
		<List>
		
		<USERENTEREDAMOUNT_P>
		<Type>Display</Type>			
		<Content><mba:out name="USERENTEREDAMOUNT" object="cache" entity="AMOUNT" /></Content>
		<Style>BodytextCol2</Style>	
		</USERENTEREDAMOUNT_P>
		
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
	
			<USERCHOSENCURRENCY_P>
			<Type>Display</Type>			
			<Content><mba:out name="USERCHOSENCURRENCYDESC" object="cache" /></Content>
			<Style>BodytextCol2</Style>			
			</USERCHOSENCURRENCY_P>	
		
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
					<Content>Account No.</Content>
					<Style>BodytextCol1</Style>
					</USERCHOSENACCID_DISPLAY>
				
				</List>
				
				<List>
	
				<USERCHOSENACCID_P>
					<Type>Display</Type>			
					<Content><mba:out name="USERCHOSENACCID" object="cache" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>		
				</USERCHOSENACCID_P>
		
		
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
			
					<OPERATIVEBRANCH_P>
							<Type>Display</Type>			
							<Content><mba:out name="OPERATIVEBRANCHDESC" object="cache" /></Content>
							<Style>BodytextCol2</Style>	
					</OPERATIVEBRANCH_P>
	
				</List>
				</ComboList>
				</ComboOPERATIVEBRANCH>
	
	
	<Line>
		<Type>LineBreak</Type>
</Line>

	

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
		<Content>Name</Content>
		<Style>BodytextCol1</Style>
	</UserNameDisplay>
	</List>
	<List>
	<USERNAME_P>
		<Type>Display</Type>			
		<Content><mba:out name="USERNAME" object="cache" /></Content>
		<Style>BodytextCol2</Style>
	</USERNAME_P>

	</List>
	</ComboList>
	</Combo5>
	
	
		
	<Line27>
		<Type>LineBreak</Type>
	</Line27>
	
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
	
	<ADDRESS_P>
		<Type>Display</Type>			
		<Content><mba:out name="ADDRESS" object="cache" /></Content>
		<Style>BodytextCol2</Style>
	</ADDRESS_P>
	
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
	
	<CITY_P>
		<Type>Display</Type>			
		<Content><mba:out name="CITY" object="cache" /></Content>
		<Style>BodytextCol2</Style>
	</CITY_P>
	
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
	
	<PINCODE_P>
		<Type>Display</Type>			
		<Content><mba:out name="PINCODE" object="cache" /></Content>
		<Style>BodytextCol2</Style>
	</PINCODE_P>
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
		<Content>Country</Content>
		<Style>BodytextCol1</Style>
	</CountryDisplay>
	</List>
	
	<List>
	
	<COUNTRY_P>
	<Type>Display</Type>			
		<Content><mba:out name="COUNTRYNAME" object="cache" /></Content>
		<Style>BodytextCol2</Style>
						
	</COUNTRY_P>
	
	</List>
	</ComboList>
	</Combo17>
		
	<Line11>
		<Type>LineBreak</Type>
	</Line11>
		
		<mba:authorization/>	
	<Line11>
		<Type>LineBreak</Type>
	</Line11>
		
		
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_OFFLINE']}" />
	<c:if test="${online=='Y'}">	
	<SubmitOnline>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit Online</Value>
		<BtnValue>Submit Online</BtnValue>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</SubmitOnline>
         </c:if>
         <linebreak>
	 			<Type>LineBreak</Type>
	</linebreak>
	
         <c:if test="${offline=='Y'}">	
	 	<SubmitOFFline>
	 		<Type>Button</Type>
	 		<DisplayType>Submit</DisplayType>
	 		<Value>Submit To RM</Value>
	 		<BtnValue>Submit To RM</BtnValue>
	 		<ValidationEnabled>True</ValidationEnabled>
	 		<Style>SelectButton</Style>
	 	</SubmitOFFline>
         </c:if> 

<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>OperativeAccountOpening_Confirm</Content>
     </helpPage>
	
	<Line6>
		<Type>LineBreak</Type>
	</Line6>

	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

	


</OperativeAccountOpening_Confirm>