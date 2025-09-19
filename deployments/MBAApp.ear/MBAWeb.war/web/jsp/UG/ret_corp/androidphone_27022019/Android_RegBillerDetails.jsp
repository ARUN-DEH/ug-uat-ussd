<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<Android_RegBillerDetails>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Biller Details</Name>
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

	
	

	<mba:set value="${ValueObject8}" var="billers" ></mba:set>
	
	

	<BILL_DETAILS>
	
	<BILLER_NAME>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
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
					<Content>Biller Type</Content>
					<Style>FBret_disp11</Style>
				</Text>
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
					<Content>Nick Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${billers.billerNickName}"/></Content>
					 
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
					<Content>Subscription Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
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
	<AUTO_PAY_REQUIRED>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Auto Pay Required</Content>
					<Style>FBret_disp11</Style>
				</Text>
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
	
	<mba:set var="status" value="Yes"></mba:set>
	<mba:choose>
	<mba:when test="${billers.autoPayRequired eq status}">
	 <Line>
		<Type>LineBreak</Type>
	</Line>

	<AUTO_PAY_MODE>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Auto Pay Mode</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${billers.autoPayMode}"/></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</AUTO_PAY_MODE>
	<mba:set var="status" value="Limit Amount"></mba:set>
	<mba:choose>
	<mba:when test="${billers.autoPayMode eq status}">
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
					<Content>Limit Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			
			<List>
				<LimitAmount>
					<Type>Display</Type>
					<Content><mba:out value="${billers.limitAmount}"/></Content>
					 
					<Style>FBret_disp22</Style>
				</LimitAmount>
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
					<Content>Debit Account</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${billers.debitAccount}"/></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</DEBIT_ACCOUNT>

</mba:when>
</mba:choose>

	</BILL_DETAILS>


 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	
<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ContinueDeleteRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Delete</Value>
					<Style>FBcancel_button</Style>
					<OnClick></OnClick>
				</ContinueDeleteRq>
			</List>
			<List>
				<ModifyBiller>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Modify</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick></OnClick>
				</ModifyBiller>
			</List>
		</ComboList>
	</ButtonCombo>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
	
</Android_RegBillerDetails>