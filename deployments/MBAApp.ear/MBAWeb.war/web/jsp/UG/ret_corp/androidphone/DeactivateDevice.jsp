<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />

<mba:set var="exDev" value="${devices[deviceIDX]}" />

<mba:cget var="C_DEACTIVATION" name="C_DEACTIVATION" />

<c:choose>
	<c:when test="${C_DEACTIVATION == 'Y'}">
		<mba:set var="alert"
			value="Current device ${exDev[1]} will be deactivated. You will be logged out." />
	</c:when>
	<c:otherwise>
		<mba:set var="alert" value="Device ${exDev[1]} will be deactivated." />
	</c:otherwise>
</c:choose>


<DeactivateDevice>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Deactivate</Name>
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

			<mba:Help />

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	<Display>
		<Type>CenterDisplay</Type>
		<Content>
			<mba:out value="${alert}" />
		</Content>
		<Style>FBretDisp1_new</Style>
	</Display>


	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<!-- hidden data start -->
	<deviceID>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out value="${exDev[1]}" />
		</Content>
	</deviceID>

	<deviceIDX>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out value="${deviceIDX}" />
		</Content>
	</deviceIDX>
	<!-- hidden data end -->

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>ManageDevices</OnClick>
				</Cancel>
			</List>

			<List>
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Ok</Value>
					<Style>FBWrapButton</Style>
				</Confirm>
			</List>

		</ComboList>
	</ButtonCombo>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam />

	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>

</DeactivateDevice>