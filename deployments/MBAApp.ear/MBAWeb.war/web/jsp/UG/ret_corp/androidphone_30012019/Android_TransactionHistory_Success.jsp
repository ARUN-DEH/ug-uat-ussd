<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_TransactionHistory_Success>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>             
             <Name>Transaction List</Name>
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
			
			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			
			<Himg2>search.png</Himg2>
            <Hlink2>Android_TxnHistory</Hlink2>
			
			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>
			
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
							<URL>Android_TransactionHistory_Success&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_IDX=${index-1}</URL>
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
                                                <Style>${ACCOUNT_BALANCE_TYPE == 'Positive' ? 'AcctdetCol2boldMini_green' : 'AcctdetCol2boldMini_red'}</Style>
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
						<URL>Android_TransactionHistory_Success&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_IDX=${index+1}</URL>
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
							<Style>H1111111111111Column11</Style>
						</SimpleDispCol>
					</List>
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content>Cr/Dr</Content>
							<Style>fbCR_DR</Style>

						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Amount</Content>
							<Style>HColumn15</Style>
						</SimpleDispCol1>
					</List>
				
				</Comlolist>
			</Combo>
		</Column1>

	</Rec1>

	<mba:set var="noOfrecs" value="${fn:length(ValueObject1)-1}"></mba:set>
		<mba:out value ="No of records ${noOfrecs}"/>
		
	 <ListViews>
	   <Type>ListView</Type>
	   <Style>MainListStyle</Style>
		<List> 		
		<mba:forEach items="${ValueObject1}" var="TransHistoryArray" varStatus="loop" >
	
		 <ListItem1>
			<ListContent>
								<Combo1>
				<Type>Combo</Type>
									<Style>ListItem_style1</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content><mba:out value="${TransHistoryArray.txnDate}"/></Content>
							<Style>Column11</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content><mba:out value="${TransHistoryArray.transRemarks}"/></Content>
							<Style>Column11</Style>
						</SimpleDispCol>
					</List>
					
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content><mba:out value="${TransHistoryArray.amtType}"/></Content>
							<Style>${TransHistoryArray.amtType == 'DR' ? 'CD_JHColumnG1' : 'CD_GreenColumn151'}</Style>
						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content><mba:out value="${TransHistoryArray.amount}"/></Content>
							<Style>${TransHistoryArray.amtType == 'DR' ? 'JHColumnG1' : 'GreenColumn151'}</Style>
						</SimpleDispCol1>
					</List>
						
				</Comlolist>
								</Combo1>
			</ListContent>
							<TargetUrl>Android_Txn_History_Details&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${loop.index}"/></TargetUrl>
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
</Android_TransactionHistory_Success>
