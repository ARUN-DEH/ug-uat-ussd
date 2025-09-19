<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['ValueObject10']}"/>	
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<ModifyBillerFields>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Modify Biller</Name>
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
	
	
				<mba:set value="${ValueObject8}" var="billers" ></mba:set>

	
	<BILLER_NAME>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Name</Content>
					<Style>Display_ActDisplays1</Style>
				</Text>
			</List>
			<List>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${billers.billerName}"/></Content>
					<Style>Fbdisplay_105</Style>
				</Text>
			</List>
		</ComboList>
	</BILLER_NAME>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<BILLER_TYPE>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Type</Content>
					<Style>Display_ActDisplays1</Style>
				</Text>
			</List>
			<List>
				
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${billers.billerDesc}"/></Content>
					 
					<Style>Fbdisplay_105</Style>
				</Text>
			</List>
		</ComboList>
	</BILLER_TYPE>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<NICK_NAME>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name</Content>
					<Style>Display_ActDisplays1</Style>
				</Text>
			</List>
			<List>
			</List>
			<List>
				<NickName>
					<Type>Text</Type>
					<Size>25</Size>
					<Rqd>True</Rqd>
					<Value><mba:out value="${billers.billerNickName}"/></Value>
					<Style>Actext3</Style>
				</NickName>
			</List>
			
		</ComboList>
	</NICK_NAME>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<SUBSCRIPTION_DATE>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Subscription Date</Content>
					<Style>Display_ActDisplays1</Style>
				</Text>
			</List>
			<List>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${billers.subscriptionDate}"/></Content>
					 
					<Style>Fbdisplay_105</Style>
				</Text>
			</List>
		</ComboList>
	</SUBSCRIPTION_DATE>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
	<c:if test="${fn:length(fn:trim(payeeFormat))>0}" > 
		<c:forEach items="${fields}" var="field" varStatus="i">
	<Line>
		<Type>LineBreak</Type>
	</Line>
		
		
		<Combo6>
			<Type>Combo</Type>
							<Style>FBretHorizontalAlign1</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>${fn:trim(fn:split(field,'|')[0])}</Content>
						<Style>FBret_disp11</Style>
					</Text>
				</List>
				<List>
										<Space1>
										<Type>Space</Type>
										<Value>&amp;#32;</Value>
										</Space1>
									</List>
									<List> 
										<Text>
											<Type>Display</Type>
											<Content><mba:out value="${billers.consumerCode}"/></Content>
											<Style>FBret_disp22</Style>
				</Text>
									</List>
							</ComboList>
						</Combo6>
		</c:forEach>
		</c:if>
		
	 <Line>
		<Type>LineBreak</Type>
	</Line>

<mba:set var="status" value="SN"></mba:set>
	<mba:choose>
	<mba:when test="${billers.regBillerType eq status}">
	
	<AUTO_PAY_RQ>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Auto Pay Required</Content>
					<Style>Display_ActDisplays1</Style>
				</Text>
			</List>
			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${billers.autoPayRequired}"/></Content>
					 
					<Style>Fbdisplay_105</Style>
				</Text>
			</List>
		</ComboList>
	</AUTO_PAY_RQ>
	
	<AUTO_PAY_REQUIRED>
	<Type>HiddenDisplay</Type>
	<Content>N</Content>
	</AUTO_PAY_REQUIRED>
	
	</mba:when>
	</mba:choose>
	
	<mba:set var="billType" value="SB"></mba:set>
	<mba:set var="bilType" value="SP"></mba:set>
	<mba:choose>
	<mba:when test="${billers.regBillerType eq billType or billers.regBillerType eq bilType}">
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
	
				 
					
			
				<AUTO_PAY_REQUIRED>
					<Type>Options</Type>
					<TSize>100</TSize>

					<Style>FBOptionDisplay3</Style>
					 <Options>
  							<mba:set var="autopay" value="${billers.autoPayRequired}"></mba:set>
								   <mba:forEach items="${ValueObject5}" var="cocd" >
									<Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                 <mba:choose>
										<mba:when test="${cocd.description eq autopay}">
										<Selected>1</Selected>
										</mba:when>
										</mba:choose>
									</Option>
									</mba:forEach>
								</Options>
					
					
				</AUTO_PAY_REQUIRED>
			</List>
			
				
			
		</ComboList>
	</Combo1>
			
		
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	
	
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
  							<mba:set var="autopaymode" value="${billers.autoPayMode}"></mba:set>
  							<Option>
								   <Content>Select</Content>
								   <Value>-1</Value>
								   </Option>
  							
								   <mba:forEach items="${ValueObject6}" var="cocd" >
								  
									<Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                 <mba:choose>
										<mba:when test="${cocd.description eq autopaymode}">
										<Selected>1</Selected>
										</mba:when>
										</mba:choose>
									</Option>
									</mba:forEach>
								</Options>
					
					
				</AUTO_PAY_MODE>
			
			          </List>
			         
		</ComboList>
	</Combo1>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<LIMIT_AMOUNT>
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
				<LimitAmount>
					<Type>Number</Type>
					<Value><mba:out value="${billers.limitAmount}"/></Value>
					 <Style>Actext3</Style>
				</LimitAmount>
			</List>
			
			
			
		</ComboList>
	</LIMIT_AMOUNT>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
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
					  <mba:set var="debitAccount" value="${billers.debitAccount}"></mba:set>
					  <Option>
								   <Content>Select</Content>
								   <Value>-1</Value>
								   </Option>
					 <mba:set var="debitAccount" value="${billers.debitAccount}"></mba:set>
					 <mba:forEach items="${ValueObject1}" var="accounts" varStatus="frmindex">
					 <Option>
			            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
			          
			            <Value><mba:out value="${frmindex.index}"/></Value>
			             <mba:choose>
								<mba:when test="${accounts.accountNumber eq debitAccount}">
								<Selected>1</Selected>
										</mba:when>
										</mba:choose>
										</Option>
			             </mba:forEach>
 						
								</Options>
					
					
				</DEBIT_ACCOUNT>
			</List>
			
			
		</ComboList>
	</Combo1>	
			</mba:when>
			</mba:choose>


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
				<ContinueModify>
		             <Type>Button</Type>
		             <DisplayType>Submit</DisplayType>
		             <Value>Continue</Value>
		             <BtnValue>Continue</BtnValue>
	                 <Style>FB_myFBSubmit</Style>
	    </ContinueModify>
			</List>
		</ComboList>
	</ButtonCombo>


<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
	
			
</ModifyBillerFields>
	