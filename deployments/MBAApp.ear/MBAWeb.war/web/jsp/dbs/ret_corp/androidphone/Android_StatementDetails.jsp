<%@ include file="CommonInclude.jsp" %>

<Android_StatementDetails>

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
	
 <mba:set var="miniStatement" value="${ValueObject1}"></mba:set>
 <mba:set var="i" value="${SELECT_ID}"></mba:set>
 <mba:set var="noOfrecs" value="${noOfrecs}"></mba:set>
 <mba:out value="${noOfrecs}"/>
 <mba:out value="${SELECT_ID}"/>	

  <mba:choose>
   <mba:when test="${noOfrecs eq 1}">
	<Combo1>
		<Type>Combo</Type>
		<Style>Acctdetback</Style>
		<ComboList>
			<List>
				<%-- <NextButton>
					<Type>HyperlinkDisplay</Type>
                    <Content>Next</Content>
                    <Style>AcctdetCol22bold</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
				</NextButton> --%>

			</List>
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
                    <Style>AcctdetCol1Previous</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
				</NextButton>

			</List>
		</ComboList>
	</Combo1>
	</mba:when>
	
	 <mba:when test="${SELECT_ID eq 0}">
		<Combo1>
		<Type>Combo</Type>
		<Style>Previous_Next_List2</Style>
		<ComboList>
			<List>
				<NextButton>
					<Type>HyperlinkDisplay</Type>
                    <Content>Next</Content>
                    <Style>AcctdetCol1Previous</Style>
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
                    <Style>AcctdetCol1Previous</Style>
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
                    <Style>AcctdetCol1Previous</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/></mba:url>
				</Previous_Button>
			</List>
			<List>
				<NextButton>
					<Type>HyperlinkDisplay</Type>
                    <Content>Next</Content>
                    <Style>AcctdetCol1Previous</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
				</NextButton>

			</List>
		</ComboList>
	</Combo1>
	<%-- <Combo1>
		<Type>Combo</Type>
		<Style>Acctdetback</Style>
		<ComboList>
			<List>
				<NextButton>
					<Type>HyperlinkDisplay</Type>
                    <Content>Next</Content>
                    <Style>AcctdetCol1</Style>
					<mba:url>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
				</NextButton>

			</List>
		</ComboList>
	</Combo1> --%>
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
					<Content><mba:out value="${miniStatement[i].transactionDate}"/></Content>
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
				       <mba:out value="${miniStatement[i].transactionDate}"/>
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
					<mba:out value="${miniStatement[i].transactionRemarks}"/>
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
						<mba:out value="${miniStatement[i].amount}"/>
						</Content>
						<!--  <Style>Trans_Details_right_content</Style>-->
						 <Style>${miniStatement[i].amountType == 'DR' ? 'AcctdetCol2boldMini_red' : 'AcctdetCol2boldMini_green'}</Style>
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
					
				   <mba:out value="${miniStatement[i].amountType}"/>
				    </Content>
					<Style>Trans_Details_right_content</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
	
	
	<mba:choose>
	<mba:when test="${not empty (miniStatement[i].instrumentId)}">
	<Combo1>
		<Type>Combo</Type>
		<Style>TransDetails_page</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${miniStatement[i].instrumentId}"/></Content>
					<Style>Trans_Details_left_content</Style>
				</Text>
			</List>
			<List>
				<ImageLink1LeftMini>
					    <Type>ImageLink</Type>
						<ImgSrc>d_cheques.png</ImgSrc>
						<%-- <URL>ChequeImage&amp;CHEQUE_NUMBER=${miniStatement[i].instrumentId}</URL> --%>
						<URL>ChequeImage&amp;CHEQUE_NUMBER=${miniStatement[i].instrumentId}&amp;CHQ=NA</URL>
					</ImageLink1LeftMini>
			</List>
		</ComboList>
	</Combo1>
	
	</mba:when>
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
			<DataTypeName>Back</DataTypeName>
			<Data>
				<BackRqd>N</BackRqd>
			</Data>
			<OnClick>Android_Ministatement</OnClick>
	</Back>
</Android_StatementDetails>
