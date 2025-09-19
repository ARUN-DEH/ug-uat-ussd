<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['ValueObject10']}"/>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<ModifyBillerPreviewConfirmation>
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
      <Content>ModifyBillerPreviewConfirmation</Content>
     </helpPage>

<mba:set value="${ValueObject8}" var="billers" ></mba:set>
	<BILL_DETAILS>
	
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
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="NickName" object="cache" /></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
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
	<AUTO_PAY_REQUIRED>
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
	</AUTO_PAY_REQUIRED>
	</mba:when>
	</mba:choose>
	
	
	
	
	<mba:set var="billType" value="SB"></mba:set>
	<mba:set var="bilType" value="SP"></mba:set>
	<mba:choose>
	<mba:when test="${billers.regBillerType eq billType or billers.regBillerType eq bilType}">
	<AUTO_PAY_REQUIRED>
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
					<Content><mba:out name="AutoPayRequired" object="cache" /></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</AUTO_PAY_REQUIRED>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	<mba:set var="autoPay" value="Y"></mba:set>
	<mba:set var="autoPayRq" value="${cm.cache['AUTO_PAY_REQUIRED']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayRq eq autoPay}">
	 
	
	<AUTO_PAY_MODE>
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
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="AutoPayMode" object="cache" /></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</AUTO_PAY_MODE>
	
		<mba:set var="autoPayMode" value="L"></mba:set>
	<mba:set var="autoPayM" value="${cm.cache['AUTO_PAY_MODE']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayM eq autoPayMode}">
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
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="LimitAmount" object="cache" /></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</LIMIT_AMOUNT>
	</mba:when>
	</mba:choose>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<DEBIT_ACCOUNT>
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
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="DebitAccount" object="cache" entity="ACCOUNTID"/></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</DEBIT_ACCOUNT>
	
	</mba:when>
	</mba:choose>
	</mba:when>
	</mba:choose>
	</BILL_DETAILS>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
<Remarks>

            		<Type>Text</Type>

					<Title>Remarks</Title>

					<Value></Value>

					<Size>25</Size>

					<Rqd>True</Rqd>

					<Style>Bodytext</Style>

</Remarks>
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	<mba:authorization/>
	
	<ModifyBillerSubmit>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<BtnValue>Submit</BtnValue>
	     <Style>SelectButton</Style>
	</ModifyBillerSubmit>
	
	


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</ModifyBillerPreviewConfirmation>
	