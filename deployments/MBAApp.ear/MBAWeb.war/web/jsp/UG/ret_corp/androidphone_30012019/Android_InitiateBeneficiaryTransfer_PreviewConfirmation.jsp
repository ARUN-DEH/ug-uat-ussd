<%@ include file="CommonInclude.jsp" %>
<Android_InitiateBeneficiaryTransfer_PreviewConfirmation>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Beneficiary Account Transfer</Name>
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

<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
        <Type>LineBreak</Type> 
</LineBreak1>
	
	
<mba:set var="account" value="${ValueObject8}"></mba:set>			
		<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<mba:set var="beneficiary" value="${ValueObject9}"></mba:set>
	<Combo2>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${beneficiary.beneficiaryNickName}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo2>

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
					<Content>Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="ENTRY_AMT" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<mba:set var="exchange" value="${ValueObject6}"></mba:set>

	<mba:set var="dummyVal" value=""></mba:set>

	<mba:choose>

	<mba:when test="${exchange != dummyVal}">
	
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Exchange Rate</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="EXCHANGE_RATE" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
		<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	</mba:when>

</mba:choose>
	
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Txn Currency</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="TXN_CRN" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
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
					<Content>Network ID</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="NETWORK_ID" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo7>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date </Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="TXN_DATE_DISPLAY" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo7>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<!-- <mba:set var="remarks" value="${ValueObject5}"></mba:set>

	<mba:set var="dummyVal" value=""></mba:set>

	<mba:choose>

	<mba:when test="${remarks != dummyVal}">
	-->
		<Combo7>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="REMARKS" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo7>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<!-- 
	</mba:when>

</mba:choose>
	 -->
	 
	 
	 <mba:forEach items="${ValueObject7}" var="notificationDetails" varStatus="rowCounter">
    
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
							<Button>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_TransactionMenuUrlRqs</OnClick>
							</Button>
					    </List>			
			<List>
				<TransRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</TransRq>
				
				</List>
		</ComboList>
	</ButtonCombo>	
	 <LineBreak1>
        <Type>LineBreak</Type> 
</LineBreak1>
<MB_TXN_TYPE>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="MB_TXN_TYPE" object="cache"/></Content>
	</MB_TXN_TYPE>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>

</Android_InitiateBeneficiaryTransfer_PreviewConfirmation>
