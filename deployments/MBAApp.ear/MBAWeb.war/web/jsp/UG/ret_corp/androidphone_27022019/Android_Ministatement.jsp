<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_Ministatement>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Accounts</Name>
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
	<mba:set var="index" value="${ACCOUNT_IDX}"/>
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>Acctdetmainhead</Style>
		<Value>DivDataType</Value>
	</DivDataType>
      <Combo>
            <Type>Combo</Type>
            <Style>Acctdetback</Style>
            <Comlolist>
                  <Combo1>
                  		<ImageLink1LeftMini>
		                  <mba:if test= "${ACCOUNT_IDX ne '0'}">
							<Type>ImageLink</Type>
							<ImgSrc>Arrow_Left.png</ImgSrc>
							<URL>Android_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_IDX=${index-1}</URL>
						  </mba:if>
						<mba:if test= "${ACCOUNT_IDX eq '0'}">
						     <Type>Display</Type>
						     <Content></Content>
						</mba:if>
						<Style>ArrowStyleLeft_BalInq</Style>
						</ImageLink1LeftMini>
                 </Combo1>
                  <Combo1>
                        <Combo>
                              <Type>Combo</Type>
                              <Style>AcctdetbackMainVertical</Style>
                              <Comlolist>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content>Account No.</Content>
                                                <Style>AcctdetCol1Mini</Style>
                                          </ChkBoxCol>
                                    </List>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content>Available Balance</Content>
                                                <Style>AcctdetCol1Mini</Style>
                                          </ChkBoxCol>
                                    </List>
                               </Comlolist>
                        </Combo>

                  </Combo1>
                  <Combo1>
                        <Combo>
                              <Type>Combo</Type>
                              <Style>AcctdetbackMainVertical</Style>
                              <Comlolist>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Content>
                                                <Style>AcctdetCol2boldMini</Style>
                                          </ChkBoxCol>
                                    </List>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content><mba:out name="AMOUNT" object="cache"/></Content>
                                                <Style>${AVAILABLE_BAL_TYPE == 'Positive' ? 'AcctdetCol2boldMini_green' : 'AcctdetCol2boldMini_red'}</Style>
                                                
                                          </ChkBoxCol>
                                    </List>
                                    
                              
                              </Comlolist>
                        </Combo>

                  </Combo1>

                  <Combo1>
                  <ImageLink1RightMini>
                  	<mba:if test= "${ACCOUNT_IDX ne ACCOUNTS_LENGTH}">
					
						<Type>ImageLink</Type>
						<ImgSrc>Arrow_White.png</ImgSrc>
						<URL>Android_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_IDX=${index+1}</URL>
					</mba:if>
					<mba:if test= "${ACCOUNT_IDX eq ACCOUNTS_LENGTH}">
						     <Type>Display</Type>
						     <Content></Content>
						</mba:if>
					<Style>ArrowStyleRight_BalInq</Style>
					</ImageLink1RightMini>
				 </Combo1>
                  
                  
            </Comlolist>
      </Combo>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<mba:choose>
		<mba:when test="${cm.cache['NO_TRANSACTIONS_FOUND'] eq 'Y'}">
			<!--<DivDataType>
				<Type>DIVStart</Type>
				<Style>FBConfirmationDiv</Style>
				<Value>DivDataType</Value>
			</DivDataType>
			
				--><LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>
			
				<List>
					<MessageDisplay>
						<Type>CenterDisplay</Type>
						<Content><mba:out name="NO_TRANSACTIONS_MSG" object="cache"/></Content>
						<Style>Display_TransactionHistory</Style>
					</MessageDisplay>
				</List>
				
				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>

			<!--<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
		--></mba:when>
	<mba:otherwise>
	
	

	<DivDataType1>
		<Type>DIVStart</Type>
		<Style>fbCheques</Style>
		<Value>DivDataType1</Value>
	</DivDataType1>

	<Column1>
		<Combo>
			<Type>Combo</Type>
			<Style>FB_TableHead</Style>
			<Comlolist>
				<List>
					<ChkBoxCol>
						<Type>Display</Type>
						<Content>Recent Transactions</Content>
						<Style>litegray</Style>
					</ChkBoxCol>
				</List>
			</Comlolist>
		</Combo>
	</Column1>
	
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>Jan_TableHead</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content>Date</Content>
			<Style>H1111111111111Column11</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Description</Content>
							<Style>J1111111Column12</Style>
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Type</Content>
							<Style>fbCR_DR</Style>

						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Amount</Content>
							<Style>fbCR_DR</Style>
						</SimpleDispCol1>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	  <mba:set var="noOfrecs" value="${fn:length(ValueObject1)}"></mba:set>
	  <mba:out value ="No of records ${noOfrecs}"/>
	   <ListViews>
	   <Type>ListView</Type>
	   <Style>MainListStyle</Style>
	 
		<List> 		
		<mba:forEach items="${ValueObject1}" var="miniStatement" varStatus="loop" >
	
		           <ListItem1>
							<ListContent>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style1</Style>
									<ComboList>
										<List>
											<SimpleDispCol1>
											<Type>Display</Type>
											<Content><mba:out value="${miniStatement.transactionDate}"/></Content>
											<Style>Column11</Style>
											</SimpleDispCol1>
										</List>
										<List>
											<SimpleDispCol2>
							                 <Type>Display</Type>
							                 <Content><mba:out value="${miniStatement.transactionRemarks}"/></Content>
							                 <Style>Column11</Style>
						                     </SimpleDispCol2>
										</List>

										<List>
											<SimpleDispCol3>
							                 <Type>Display</Type>
							                 <Content><mba:out value="${miniStatement.amountType}"/></Content>
							                 <Style>${miniStatement.amountType == 'DR' ? 'CD_JHColumnG1' : 'CD_GreenColumn151'}</Style>
						                    </SimpleDispCol3>
										</List>
										<List>
											<SimpleDispCol4>
											<Type>Display</Type>
											<Content><mba:out value="${miniStatement.amount}"/></Content>
											<Style>${miniStatement.amountType == 'DR' ? 'JHColumnG1' : 'GreenColumn151'}</Style>
											</SimpleDispCol4>
										</List>
									</ComboList>
								</Combo1>
							</ListContent>
							<TargetUrl>Android_StatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${loop.index}"/></TargetUrl>
						</ListItem1>
			</mba:forEach>
			</List>
		</ListViews>

	

<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	</mba:otherwise>
	
	</mba:choose>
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
</Android_Ministatement>
