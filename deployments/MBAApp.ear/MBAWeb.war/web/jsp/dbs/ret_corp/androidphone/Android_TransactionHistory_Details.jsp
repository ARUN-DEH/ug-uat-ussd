<%@ include file="CommonInclude.jsp" %>


<Android_TransactionHistory_Details>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Transaction Details</Name>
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
			
			<Himg2>search.png</Himg2>
            <URL>Android_TxnHistory&amp;menuId=TRNHIS</URL>
			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
			<mba:Help/>
			 <Endflg>EndHere</Endflg>
             <Flg>Y</Flg>
		</Data>
	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style></Style>
		<Value>DivDataType</Value>
	</DivDataType>
 <mba:set var="TransHistoryArray" value="${ValueObject1}"></mba:set>
 <mba:set var="i" value="${SELECT_ID}"></mba:set>
 <mba:set var="noOfrecs" value="${noOfrecs}"></mba:set>
 <mba:choose>
 <mba:when test="${noOfrecs eq 1}">
	<Combo1>
		<Type>Combo</Type>
		<Style>Acctdetback</Style>
		<ComboList>
			<!-- <List>
				<NextButton>
					<Type>HyperlinkDisplay</Type>
                    <Content>Next</Content>
                    <Style>AcctdetCol22bold</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
				</NextButton>

			</List> -->
		</ComboList>
	</Combo1>
				
	</mba:when>
 <mba:when test="${SELECT_ID eq 0}">
	<Combo1>
		<Type>Combo</Type>
		<Style>Acctdetback</Style>
		<ComboList>
			<List>
				<NextButton>
					<Type>HyperlinkDisplay</Type>
                    <Content>Next</Content>
                    <Style>AcctdetCol22bold</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
				</NextButton>

			</List>
		</ComboList>
	</Combo1>
				
	</mba:when>
	<mba:when test="${SELECT_ID eq noOfrecs-1}">
     <Combo1>
		<Type>Combo</Type>
		<Style>Acctdetback</Style>
		<ComboList>
			<List>
				<Previous_Button>
				    <Type>HyperlinkDisplay</Type>
                    <Content>Previous</Content>
                    <Style>AcctdetCol11</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/></mba:url>
				</Previous_Button>
			</List>
		</ComboList>
	</Combo1>
	</mba:when>
	<mba:otherwise>
   <Combo1>
		<Type>Combo</Type>
		<Style>Acctdetback</Style>
		<ComboList>
			<List>
				<Previous_Button>
				    <Type>HyperlinkDisplay</Type>
                    <Content>Previous</Content>
                    <Style>AcctdetCol11</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/></mba:url>
				</Previous_Button>
			</List>
		</ComboList>
	</Combo1>
	<Combo1>
		<Type>Combo</Type>
		<Style>Acctdetback</Style>
		<ComboList>
			<List>
				<NextButton>
					<Type>HyperlinkDisplay</Type>
                    <Content>Next</Content>
                    <Style>AcctdetCol22bold</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
				</NextButton>

			</List>
		</ComboList>
	</Combo1>
	</mba:otherwise>
	</mba:choose>
	<Combo1>
		<Type>Combo</Type>
		<Style>TransDetails_page</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>Trans_Details_left_content</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${TransHistoryArray[i].txnDate}"/></Content>
					<Style>Trans_Details_right_content</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
	<Combo1>
		<Type>Combo</Type>
		<Style>TransDetails_page</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Value Date</Content>
					<Style>Trans_Details_left_content</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
				       <mba:out value="${TransHistoryArray[i].txnDate}"/>
					</Content>
					<Style>Trans_Details_right_content</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
    <Combo1>
		<Type>Combo</Type>
		<Style>TransDetails_page</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Descriptions</Content>
					<Style>Trans_Details_left_content</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
					<mba:out value="${TransHistoryArray[i].transRemarks}"/>
					</Content>
					<Style>Trans_Details_right_content</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
	
	<Combo1>
			 <Type>Combo</Type>
			 <Style>TransDetails_page</Style>
			 <ComboList>
				 <List>
					<Text>
						<Type>Display</Type>
						<Content>Amount</Content>
						<Style>Trans_Details_left_content</Style>
					</Text>
				</List>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>
						<mba:out value="${TransHistoryArray[i].amount}"/>
						</Content>
						<Style>Trans_Details_right_content</Style>
					</Text>
				</List>
		   </ComboList>
	</Combo1>
	<Combo1>
		<Type>Combo</Type>
		<Style>TransDetails_page</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Transactions Type</Content>
					<Style>Trans_Details_left_content</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
					Funds Transfer 
						<%-- <mba:out name="BILL_DATE" object="cache" /> --%>
					</Content>
					<Style>Trans_Details_right_content</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
	
	<mba:choose>
	 <mba:when test="${SELECT_ID eq 0}">
		<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<NextButton>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Next</Value>
					<OnClick>Android_TraxnHistoryDetails&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></OnClick>
					<Style>FB_myFBSubmit</Style>
				</NextButton>
				

			</List>
		</ComboList>
	    </ButtonCombo>
	</mba:when>
	<mba:otherwise>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Previous_Button>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Previous</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_TraxnHistoryDetails&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/></OnClick>
				</Previous_Button>
			</List>
			<List>
				<NextButton>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Next</Value>
					<OnClick>Android_TraxnHistoryDetails&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></OnClick>
					<Style>FB_myFBSubmit</Style>
				</NextButton>
				

			</List>
		</ComboList>
	</ButtonCombo>
	</mba:otherwise>
	</mba:choose>
	
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<DivDataType1>
		<Type>DIVStart</Type>
		<Style>fbCheques</Style>
		<Value>DivDataType1</Value>
	</DivDataType1>
	

	
	

<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_TransactionHistory_Details>
