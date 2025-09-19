<%@ include file="CommonInclude.jsp" %>
<Android_ViewRecTransferDetails>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Transfer Details</Name>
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

			

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<mba:set var="frmAct" value="${ValueObject3}"/>
	<mba:set var="transfer" value="${ValueObject4}"/>
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${frmAct.accountNumber}" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

<mba:set var="toAct" value="${ValueObject9}"/>
<mba:set var="txnType" value="${ValueObject10}"></mba:set>	
<mba:set var="dummyVal" value="XFR_TRANSFER"></mba:set>
<mba:set var="txnStatus" value="${ValueObject5}"></mba:set>	
<mba:set var="dummyStatus" value="CAN"></mba:set>
<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<mba:choose>
					<mba:when test="${txnType eq dummyVal}">
					<Content><mba:out value="${toAct.accountNumber}" entity="ACCOUNTID"/></Content>
					</mba:when>
					<mba:otherwise>
					<Content><mba:out value="${toAct.beneficiaryNickName}"/></Content>
					</mba:otherwise>
					</mba:choose>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.totalAmount}"/> <mba:out value="${transfer.transactionCurrency}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.transactionDate}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo7>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Frequency</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.recurringFrequency}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo7>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo8>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Installments</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.noOfInstallments}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo8>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<mba:set var="frequency" value="Every N Days"></mba:set>
	
	<mba:choose>
	<mba:when test="${transfer.recurringFrequency eq frequency}">
	
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>No. Of Days</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.noOfDays}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo9>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	</mba:when>
				</mba:choose>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<EditRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Edit</Value>
					<Style>FB_myFBSubmit</Style>
					<ShowAlertOnClick>EditBox_dialog</ShowAlertOnClick>
				</EditRq>
			</List>
			<StopCompleteRq>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>Stop</Value>
				<Style>FB_myFBSubmit</Style>
				<OnClick>Stop_ScheduledRecurringTxnInstance</OnClick>
			</StopCompleteRq>

		</ComboList>
	</ButtonCombo>

	<EditBox_dialog>
		<Type>Dialog</Type>


		<Style>dialogText2</Style>
		<Message>
			<Type>Display</Type>
			<mba:choose>
			<mba:when test="${txnStatus  eq dummyStatus}">
			<Content> This transaction will be unstopped if you continue with modification.Would you like to Edit Transfer?</Content>
			</mba:when>
			<mba:otherwise>
			<Content>Would you like to Edit Transfer?</Content>
			</mba:otherwise>
			</mba:choose>
			<Style>dialogText</Style>
		</Message>
		<com>
			<Type>Combo</Type>
			<Style>FB_Buttoncombo</Style>
			<ComboList>
				<List>
					<YesRq>
						<Type>Button</Type>
						<DisplayType>DialogButton</DisplayType>
						<Value>Yes</Value>
						<Style>DialogButtonStyle</Style>
						<Target Action="Continue">Android_EditRecTransfer</Target>
					</YesRq>
				</List>
				<List>
					<NoRq>
						<Type>Button</Type>
						<DisplayType>DialogButton</DisplayType>
						<Value>No</Value>
						<Style>cancelButtonStyle1</Style>
						<Target Action="Dismiss">Android_ViewRecTransferDetails</Target>
					</NoRq>
				</List>
			</ComboList>
		</com>
		<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	</EditBox_dialog>
	

<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Android_ViewRecTransferDetails>