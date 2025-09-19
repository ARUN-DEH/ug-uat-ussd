<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}" />
<c:set var="billerName"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}" />
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_AddNewBillerDetalsEntry>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Add Biller</Name>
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


			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>



	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Biller Name</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				
			</List>
			<List>
				
					<Cheques>
						<Type>Display</Type>
						<Content>${fn:split(billerName,delim)[0] } </Content>
						<Style>Fbdisplay_105</Style>
					</Cheques>
				
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Biller Type</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				
			</List>
			<List>
				
					<BILLER_TYPE_DESC>
						<Type>Display</Type>
						<Content><mba:out name="BillerTypeDesc" object="cache" /></Content>
						<Style>Fbdisplay_105</Style>
					</BILLER_TYPE_DESC>
				
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Nick Name</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				
			</List>
			
			<List>
				<BILLER_NICK_NAME>
					<Type>Text</Type>
					<Rqd>True</Rqd>
					<Value></Value>
					<PlaceHolder></PlaceHolder>
					<Style>Actext3</Style>
				</BILLER_NICK_NAME>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Subscription Date</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				
			</List>
			<List>
			<TXN_DATE>
					<Type>Date</Type>
					<Placeholder></Placeholder>
					<Size>35</Size>
					<Style>Actext3</Style>
					
			</TXN_DATE>
			</List>
			
			
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<c:set var="selectedBiller" value="${ValueObject5[billersIndex]}" ></c:set>	
	<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
	
	<c:if test="${fn:length(fn:trim(payeeFormat))>0}" >
		<c:forEach items="${fields}" var="field" varStatus="i">
		
		
		
		<Combo6>
			<Type>Combo</Type>
			<Style>combo1Style_Act</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>${fn:split(field,'|')[0]}</Content>
						<Style>Display_ActDisplays1</Style>
					</Text>
				</List>
				<List>
					<ConsumerCode${i.index}>
					<c:choose>
					<c:when test="${fn:length(fn:split(field,'|'))>3}">
						<c:choose>
						<c:when test="${fn:split(field,'|')[3] eq 'NUMERIC'}">
						<Type>Number</Type>
						</c:when>
						<c:otherwise>
					<Type>Text</Type>
					</c:otherwise>
					</c:choose>
					</c:when>
					<c:otherwise>
					<Type>Text</Type>
					</c:otherwise>
					</c:choose>
						
						<Size>${fn:split(field,'|')[2]}</Size>
						<Value></Value>
						<PlaceHolder></PlaceHolder>
						<Rqd>True</Rqd>
						<Style>Actext3</Style>
					</ConsumerCode${i.index}>
				</List>
				
				
				
			</ComboList>
				
		
		</Combo6>
			<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		</c:forEach>
	</c:if>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
			
			
	
	
	<mba:set var="billerType" value="${cm.cache['BILLER_TYPE']}"></mba:set>
	<mba:choose>
	<mba:when test="${billerType eq 'SN' or billerType eq SN }">	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Auto Pay Required</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				
			</List>
			<List>
				
					<AUTO_PAY_REQ>
						<Type>Display</Type>
						<Content><mba:out name="AUTO_PAY_REQ" object="cache" /></Content>
						<Style>Display_ActDisplays1</Style>
					</AUTO_PAY_REQ>
				<AUTOPAY>
		<Type>HiddenDisplay</Type>
		<Content>N</Content>
	</AUTOPAY>
			</List>
		</ComboList>
	</Combo1>
	
	
	</mba:when>
	</mba:choose>
	
	
	<mba:set var="billerType" value="${cm.cache['BILLER_TYPE']}"></mba:set>
	<mba:choose>
	<mba:when test="${billerType eq 'SP' or billerType eq SP or  billerType eq 'SB' or billerType eq SB}">	
	
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Auto Pay Required</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

			<List>
	
				 <AUTOPAY>
					<Type>Options</Type>
					<TSize>100</TSize>

					<Style>FBOptionDisplay3</Style>

		
		<Options>
			<mba:forEach items="${ValueObject6}" var="cocd" >
								  <Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
  							</Option>
  							</mba:forEach>
		</Options>
	</AUTOPAY>
	</List>
	
	
						
						
		</ComboList>
	</Combo1>
		
	
		
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Auto Pay Mode</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

			<List>
	
			<AUTO_PAY_MODE>
					
					<Type>Options</Type>
					<TSize>100</TSize>

					<Style>FBOptionDisplay3</Style>

		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
				<Selected>1</Selected>
			</Option>
			<mba:forEach items="${ValueObject7}" var="cocd" >
								  <Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
  							</Option>
  							</mba:forEach>
		</Options>
	</AUTO_PAY_MODE>
			
			</List>
		</ComboList>
	</Combo1>
	
		
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Limit Amount</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			
					<List>
				<BILLER_LIMIT_AMOUNT>
					<Type>Number</Type>
					<Value></Value>
					<Placeholder></Placeholder>
					<Style>Actext3</Style>
				</BILLER_LIMIT_AMOUNT>
			</List>
			
			
			
			
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	

	

					
					
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Debit Account</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<DEBIT_ACCOUNT>
					<Type>Options</Type>
					<TSize>100</TSize>

					<Style>FBOptionDisplay3</Style>
			<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
				<Selected>1</Selected>
			</Option>

				  <mba:forEach items="${ValueObject1}" var="accounts">
							<Option>
								<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
								<Value><mba:out value="${accounts.accountNumber}" />|<mba:out value="${accounts.accountType}" />|<mba:out value="${accounts.bankCode}" />|<mba:out value="${accounts.branchCode}" />|<mba:out value="${accounts.currencyCode}" />|<mba:out value="${accounts.accountNickName}" /></Value>
							</Option>
						</mba:forEach>
						
					</Options>
					
</DEBIT_ACCOUNT>
		</List>
		</ComboList>
	</Combo1>
		
		
			</mba:when>
			</mba:choose>
			
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_PaymentMenu</OnClick>
				</ButtonCancel>
			</List>
			<List>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>Android_BillerDetailsConfirm</OnClick>
				</Continue>
			</List>
		</ComboList>
	</ButtonCombo>	
	
	
	
	
	<BILLER_NAME>
	<Type>HiddenDisplay</Type>
		<Content>${billerName}</Content>
	</BILLER_NAME>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
	               <Type>Custom</Type>
					<DataTypeName>CustomBack</DataTypeName>
	              <Data>
	                        <BackRqd>Y</BackRqd>
	              </Data>        
    	</Back>


</Android_AddNewBillerDetalsEntry>

