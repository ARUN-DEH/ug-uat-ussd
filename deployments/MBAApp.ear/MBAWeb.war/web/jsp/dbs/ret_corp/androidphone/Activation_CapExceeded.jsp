<%@ include file="CommonInclude.jsp" %>

<mba:cget var="maxActiveDevices" name="MAX_ACTIVE_DEVICES" />
<mba:set var="MESSAGE_DESCRIPTION" value="Activation is allowed on only on maximum of ${maxActiveDevices} devices. Do you want to deactivate any activated devices to activate this device?" />

<Activation_CapExceeded>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Activation</Name>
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

			<!-- <Himg1>More_icon.png</Himg1> <Hlink1>NoPageLink</Hlink1> -->
			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
		
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Text>
		<Type>Display</Type>
		<Content>Activation capacity exceeded</Content>
		<Style>centerParaDis</Style>
	</Text>


<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBConfirmationCombo</Style>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content></Content>
					<Style>FBConfirmationMsgDisp</Style>
				</Display>
			</List>
			<List>
				<Display>
					<Type>Display</Type>
					<Content><mba:out value="${MESSAGE_DESCRIPTION}"/></Content>
					<Style>FBretDisp1</Style>
				</Display>
			</List>
		</ComboList>
	</Combo1>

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
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_LoginRq.xml</OnClick>
				</Cancel>
			</List>
			<List>
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Confirm</Value>
					<Style>FBGobuttonAcc</Style>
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
	     <BackRqd>N</BackRqd>
	    </Data>        
  	</Back>
	
	
</Activation_CapExceeded>