<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<ModifyBillerPreviewConfirmation>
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
					<Content>Biller Type</Content>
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
					<Content>Nick Name</Content>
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
					<Content>Subscription Date</Content>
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
	
	<mba:set var="autoPay" value="Y"></mba:set>
	<mba:set var="autoPayRq" value="${cm.cache['AUTO_PAY_REQUIRED']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayRq eq autoPay}">
	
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
					<Content>Limit Amount</Content>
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
					<Content>Debit Account</Content>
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
					<Content><mba:out name="DebitAccount" object="cache" entity="ACCOUNTID" /></Content>
					 
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</DEBIT_ACCOUNT>
	</mba:when>
	</mba:choose>
	</BILL_DETAILS>
	
	
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
					<Display>
						<Type>Display</Type>
						<Content>Remarks</Content>
						<Style>FBret_disp11</Style>
					</Display>
			</List>
			<List>
					<Remarks>
						<Type>Text</Type>
						<Value></Value>
						<Size>25</Size>
						<Rqd>True</Rqd>
						<Style>Akh_FBText5</Style>
					</Remarks>
				</List>
		</ComboList>
	</Combo1>
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	<mba:authorization/>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_PaymentMenu</OnClick>
				</ButtonCancel>
			</List>
			<List>
	<ModifyBillerSubmit>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<BtnValue>Submit</BtnValue>
	     <Style>FB_myFBSubmit</Style>
	</ModifyBillerSubmit>
</List>
		</ComboList>
	</ButtonCombo>	

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
			
</ModifyBillerPreviewConfirmation>
	