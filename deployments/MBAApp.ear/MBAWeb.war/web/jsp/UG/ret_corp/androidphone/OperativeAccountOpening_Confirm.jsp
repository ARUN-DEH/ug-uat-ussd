<%@ include file="CommonInclude.jsp" %>

<OperativeAccountOpening_Confirm>

<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Open Operative Account</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<mba:Help/> 
			
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<PROCESS_DATE_P>
					<Type>Display</Type>
					<Content><mba:out name="PROCESS_DATE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</PROCESS_DATE_P>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Minimum Opening Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<USERENTEREDAMOUNT_P>
					<Type>Display</Type>
					<Content><mba:out name="USERENTEREDAMOUNT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</USERENTEREDAMOUNT_P>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<USERCHOSENCURRENCY_P>
					<Type>Display</Type>
					<Content><mba:out name="USERCHOSENCURRENCYDESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</USERCHOSENCURRENCY_P>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<USERCHOSENACCID_P>
					<Type>Display</Type>
					<Content><mba:out name="USERCHOSENACCID" object="cache" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</USERCHOSENACCID_P>
			</List>
		</ComboList>
	</Combo6>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	

	

	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Operative Branch</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<OPERATIVEBRANCH_P>
					<Type>Display</Type>
					<Content><mba:out name="OPERATIVEBRANCHDESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</OPERATIVEBRANCH_P>
			</List>
		</ComboList>
	</Combo9>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Text1>
		<Type>Display</Type>
		<Content>Personal Details</Content>
		<Style>SR_OperativeAcText</Style>
	</Text1>
	<Combo91>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<USERNAME_P>
					<Type>Display</Type>
					<Content><mba:out name="USERNAME" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</USERNAME_P>
			</List>
		</ComboList>
	</Combo91>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo92>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Address</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<ADDRESS_P>
					<Type>Display</Type>
					<Content><mba:out name="ADDRESS" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</ADDRESS_P>
			</List>
		</ComboList>
	</Combo92>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo93>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>City</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<CITY_P>
					<Type>Display</Type>
					<Content><mba:out name="CITY" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</CITY_P>
			</List>
		</ComboList>
	</Combo93>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo94>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Postal Code</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<PINCODE_P>
					<Type>Display</Type>
					<Content><mba:out name="PINCODE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</PINCODE_P>
			</List>
		</ComboList>
	</Combo94>
	
		
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo95>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Country</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<COUNTRY_P>
					<Type>Display</Type>
					<Content><mba:out name="COUNTRYNAME" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</COUNTRY_P>
			</List>
		</ComboList>
	</Combo95>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<mba:authorization/>	
	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_OFFLINE']}" />
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
	
			<List>
			
				<CancelButton>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>	
					<OnClick>Android_ServiceRqs</OnClick>				
				</CancelButton>
			</List>
				<List>
				
				<c:if test="${online=='Y'}">
				
				<SubmitOnline>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Submit Online</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>SR_OperativeAc3</OnClick>
				</SubmitOnline>
				
				 </c:if>
				
				<c:if test="${offline=='Y'}">
				
				<SubmitOFFline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit to RM</Value>
					<Style>FB_myFBSubmit</Style>					
				</SubmitOFFline>
				
				 </c:if>
	
			</List>
				
		</ComboList>
	</ButtonCombo>	
	
	
	
	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1><LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
	


</OperativeAccountOpening_Confirm>