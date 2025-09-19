<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['ValueObject10']}"/>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<ModifyBillerFields>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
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
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Modify Biller</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Logout</Value>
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
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
		
		
		
		</ComboList>
	</Combo1>
      
      <Line>
		<Type>LineBreak</Type>
	</Line>

<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ModifyBillerFields</Content>
     </helpPage>

<mba:set value="${ValueObject8}" var="billers" ></mba:set>
	
	
	<BILLER_NAME>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Name:</Content>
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
					<Content><mba:out value="${billers.billerName}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</BILLER_NAME>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<BILLER_TYPE>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Type:</Content>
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
					<Content><mba:out value="${billers.billerDesc}"/></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</BILLER_TYPE>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<NICK_NAME>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Nick Name:</Content>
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
				<NickName>
					<Type>Text</Type>
					<Value><mba:out value="${billers.billerNickName}"/></Value>
					  <Rqd>True</Rqd>
					<Style>FBret_disp22</Style>
				</NickName>
			</List>
		</ComboList>
	</NICK_NAME>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<SUBSCRIPTION_DATE>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Subscription Start Date:</Content>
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
					<Content><mba:out value="${billers.subscriptionDate}"/></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</SUBSCRIPTION_DATE>
	
	
	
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
						<Content>${fn:trim(fn:split(field,'|')[0])} :</Content>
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
					<Content>Auto Pay Required:</Content>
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
					<Content><mba:out value="${billers.autoPayRequired}"/></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</AUTO_PAY_RQ>
	<AUTO_PAY_REQUIRED>
	<Type>HiddenDisplay</Type>
	<Content>No</Content>
	</AUTO_PAY_REQUIRED>
	</mba:when>
	</mba:choose>
	
	<mba:set var="billType" value="SB"></mba:set>
	<mba:set var="bilType" value="SP"></mba:set>
	<mba:choose>
	<mba:when test="${billers.regBillerType eq billType or billers.regBillerType eq bilType}">
	
	
	<AUTO_PAY_RQD>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Auto Pay Required:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
		
			<List>
				<AUTO_PAY_REQUIRED>
					<Type>Options</Type>
					<TSize>100</TSize>								
					<Style>FBOptionDisplay2</Style>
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
			            <List>
										<xxxx>
											<Display>
												<Type>Display</Type>
												<Content></Content>
												<Style>Display_Act</Style>
											</Display>
										</xxxx>
						</List>		



			
		</ComboList>
	</AUTO_PAY_RQD>
	
	
	
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<AutoPayMode>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Auto Pay Mode:</Content>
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
				<AUTO_PAY_MODE>
					<Type>Options</Type>
					<TSize>100</TSize>								
					<Style>FBOptionDisplay2</Style>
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
			            <List>
										<xxxx>
											<Display>
												<Type>Display</Type>
												<Content></Content>
												<Style>Display_Act</Style>
											</Display>
										</xxxx>
						</List>		

		</ComboList>
	</AutoPayMode>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<LIMIT_AMOUNT>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Limit Amount:</Content>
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
				<LimitAmount>
					<Type>Number</Type>
					<Value><mba:out value="${billers.limitAmount}"/></Value>
					<Style>FBret_disp22</Style>
				</LimitAmount>
			</List>
		</ComboList>
	</LIMIT_AMOUNT>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	<DebitAccount>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Debit Account:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			
			<List>
				<DEBIT_ACCOUNT>
					 <Type>Options</Type>
					 <TSize>100</TSize>								
					 <Style>FBOptionDisplay2</Style>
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
			            <List>
										<xxxx>
											<Display>
												<Type>Display</Type>
												<Content></Content>
												<Style>Display_Act</Style>
											</Display>
										</xxxx>
						</List>	
		</ComboList>
	</DebitAccount>
	
	</mba:when>
	</mba:choose>
	
	

	
	<ContinueModify>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<BtnValue>Continue</BtnValue>
	     <Style>SelectButton</Style>
	</ContinueModify>


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</ModifyBillerFields>
	