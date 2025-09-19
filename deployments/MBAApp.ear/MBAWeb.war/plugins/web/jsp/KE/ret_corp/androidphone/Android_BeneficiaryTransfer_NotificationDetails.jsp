<%@ include file="CommonInclude.jsp" %>
<Android_BeneficiaryTransfer_NotificationDetails>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Beneficiary Account Transfer</Name>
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
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

				
	<!-- Segment view Starts here  -->				
			
		
			<Display>
				<Type>Display</Type>
				<Content>Payment Confirmation Details</Content>
				<Style>FBJAmount</Style>
			</Display>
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
						<xxxx>
							<Display>
								<Type>Display</Type>
								<Content>Channel</Content>
								<Style>Display_Act2</Style>
							</Display>
						</xxxx>
					</List>

					<List>
						<xxxx>
							<Display>
								<Type>Display</Type>
								<Content>Address</Content>
								<Style>Display_Act1</Style>
							</Display>
						</xxxx>
					</List>
				</ComboList>
			</Combo1>
							
			<mba:set var="sms" value="SMS"></mba:set>
	   		<mba:set var="email" value="Email"></mba:set>
	   		<mba:set var="fax" value="FAX"></mba:set>
	   		<mba:set var="select" value="SELECT"></mba:set>
			<mba:forEach items="${ValueObject7}" var="notification" varStatus="rowCounter" begin="0">
			<Combo1>
				<Type>Combo</Type>
				<Style>combo1Style_Act</Style>
				
				<ComboList>
					
						<List>
							<NOTIFICATION_CHANNEL${rowCounter.index+1}>
								<Type>Options</Type>
								<TSize>100</TSize>
								<Style>FBOptionDisplay2</Style>
								<Options>
									<Option>
										<Content>Select</Content>
										<Value>Select</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq select}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
									<Option>
										<Content>SMS</Content>
										<Value>SMS</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq sms}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
									<Option>
										<Content>Email</Content>
										<Value>Email</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq email}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
									<Option>
										<Content>Fax</Content>
										<Value>Fax</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq fax}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
								</Options>
							</NOTIFICATION_CHANNEL${rowCounter.index+1}>
						</List>
						<List>
							<xxxx>
								<NOTIFICATION_ADDRESS${rowCounter.index+1}>
									<Type>Text</Type>
									<size>10</size>
									<Style>Actext3</Style>
									<Value><mba:out value="${notification.notificationAddress}"/></Value>
								</NOTIFICATION_ADDRESS${rowCounter.index+1}>
							</xxxx>
						</List>
					
				</ComboList>
			</Combo1>
			</mba:forEach>
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>

			<ButtonCombo>
				<Type>Combo</Type>
				<Style>FBRetailComboStyle</Style>
				<ComboList>
					<List>
					<Button>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_TransactionMenuUrlRqs</OnClick>
							</Button>
					</List>
					<List>
						<Continue>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<BtnValue>Continue</BtnValue>
							<Value>Confirm</Value>
							<Style>FB_myFBSubmit</Style>
						</Continue>
					</List>
				</ComboList>
			</ButtonCombo>
			<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
		
	<!-- Segment view Ends here  -->

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
		</UserType>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_BeneficiaryTransfer_NotificationDetails>

	
