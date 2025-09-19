<%@ include file="CommonInclude.jsp" %>
<Android_PreviewAddOtherBankBeneficiary>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Add Beneficiary</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Head_Image>xxx xxx 7590 INR</Head_Image>
			<Head_Content1>Steve</Head_Content1>
			<Head_Content2>27th June 2012 |15:45:54</Head_Content2>
			<Head_Content3>xxx xxx 7590 INR</Head_Content3>
			<dummy>dummy</dummy>
			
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
			
			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
			<mba:Help/>
			<Endflg>EndHere</Endflg>
           	<Flg>Y</Flg>
		</Data>
	</HeaderCustom>	

	
	<Display>
					<Type>Display</Type>
					<Content>Beneficiary Details</Content> 
					<Style>FBJAmount</Style> 
				</Display>
				
				
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
		
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Beneficiary Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_NAME" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_NICK_NAME" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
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
					<Content>Account No</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_ACCT_NUMBER" object="cache" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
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
					<Content>Account type</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_ACCOUNT_TYPE_DISP" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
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
					<Content>Currency</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_ACCT_CRN" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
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
					<Content>Network Type</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="BNF_NETWORK_TYPE_DISP" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<mba:if test="${USERTYPE eq '2'}">
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Access Type</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="ACCESS_TYPE" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
		</mba:if>
	<mba:set var="bank" value="${ValueObject3}"/>	
	
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Bank</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="USER_SELECTED_BANK" object="cache"/></Content> <%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>	
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Routing Number</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="Routing_Num" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends --%>	
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Display>
		<Type>Display</Type>
		<Content>Confirmation Details Via</Content>
		<Style>FBJAmount</Style>
	</Display>
		
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
			
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
			
	<mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
    
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${notificationDetails.notificationChannel}</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${notificationDetails.notificationAddress}</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	</mba:forEach>
	
	<mba:authorization/>
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
			
		<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>	
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			
			<List>
				
				<CancelRq>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>Cancel</Value>
				<Style>FBcancel_button</Style>
				<OnClick>Android_TransactionMenu</OnClick>
				</CancelRq>
			</List>
			
			<List>
				<SubmitRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</SubmitRq>
	
			</List>	
		</ComboList>
	</ButtonCombo>	
	 <LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Android_PreviewAddOtherBankBeneficiary>
