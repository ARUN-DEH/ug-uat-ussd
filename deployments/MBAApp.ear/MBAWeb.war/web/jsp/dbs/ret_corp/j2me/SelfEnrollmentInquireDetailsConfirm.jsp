<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentInquireDetailsConfirm>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Inquire Registration Status</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>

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
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request ID</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<RequestID>
					<Type>Display</Type>
					<Content><mba:out value="${REQUEST_ID_OUTPUT}"/></Content>
					<Style>BodytextCol2</Style>
				</RequestID>
			</List>
		</ComboList>
	</Combo1>

	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request Type</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<RequestType>
					<Type>Display</Type>
					<Content>Offline</Content>
					<Style>BodytextCol2</Style>
				</RequestType>
			</List>
		</ComboList>
	</Combo2>

	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request Date</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<RequestDate>
					<Type>Display</Type>
					<Content><mba:out value="${REQUEST_DATE}"/></Content>
					<Style>BodytextCol2</Style>
				</RequestDate>
			</List>
		</ComboList>
	</Combo3>

	<Combo4>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request Status</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<RequestStatus>
					<Type>Display</Type>
					<%-- <Content>
						<mba:if test="${REQUEST_STATUS eq 'PEN'}">
							Pending
						</mba:if>
						<mba:if test="${REQUEST_STATUS eq 'APR'}">
							Approved
						</mba:if>
						<mba:if test="${REQUEST_STATUS eq 'REJ'}">
							Rejected
						</mba:if>
						<mba:if test="${REQUEST_STATUS eq 'CLS'}">
							Closed
						</mba:if>
					</Content> --%>
					<Content>Approved</Content>
					<Style>BodytextCol2</Style>
				</RequestStatus>
			</List>
		</ComboList>
	</Combo4>

	<Combo5>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Name</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Name>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.firstName}"/> <mba:out value="${USERDEATILSVO.middleName}"/> <mba:out value="${USERDEATILSVO.lastName}"/></Content>
					<Style>BodytextCol2</Style>
				</Name>
			</List>
		</ComboList>
	</Combo5>

	<Combo6>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Customer ID</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<CustomerID>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.customerId}"/></Content>
					<Style>BodytextCol2</Style>
				</CustomerID>
			</List>
		</ComboList>
	</Combo6>

	<Combo7>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<AccountNo>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.accountId}"/></Content>
					<Style>BodytextCol2</Style>
				</AccountNo>
			</List>
		</ComboList>
	</Combo7>

	<Combo8>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Gender</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Gender>
					<Type>Display</Type>
					<%-- <Content><mba:out value="${USERDEATILSVO.gender}"/></Content> --%>
					<%-- <mba:set var="male" value="M"></mba:set>
					<mba:set var="female" value="F"></mba:set> --%>
					<Content>
						<mba:if test="${USERDEATILSVO.gender eq 'M'}">
							Male
						</mba:if>
						<mba:if test="${USERDEATILSVO.gender eq 'F'}">
							Female
						</mba:if>
					</Content>
					<Style>BodytextCol2</Style>
				</Gender>
			</List>
		</ComboList>
	</Combo8>

	<Combo9>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date of Birth</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<DOB>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.dob}"/></Content>
					<Style>BodytextCol2</Style>
				</DOB>
			</List>
		</ComboList>
	</Combo9>

	<Combo10>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mobile Number</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<MobileNo>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.mobileNumber}"/></Content>
					<Style>BodytextCol2</Style>
				</MobileNo>
			</List>
		</ComboList>
	</Combo10>

	<Combo11>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Email ID</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<EmailID>
					<Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.emailId}"/></Content>
					<Style>BodytextCol2</Style>
				</EmailID>
			</List>
		</ComboList>
	</Combo11>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
		<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
				<OnClick>SignOnRetRq_Pwd</OnClick>			
			</mba:when>
			<mba:otherwise>
				<OnClick>SignOnRetRq_OTP</OnClick>			
			</mba:otherwise>  
	    </mba:choose>   
 	</CancelRq>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentInquireDetailsConfirm</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentInquireDetailsConfirm>
