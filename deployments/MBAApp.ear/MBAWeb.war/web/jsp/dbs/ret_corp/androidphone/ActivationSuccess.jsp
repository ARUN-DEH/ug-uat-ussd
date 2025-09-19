<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devicename" name="Activation_DeviceName" />
<mba:set var="CONFIRM_MPIN_MESSAGE" value="You have been activated successfully for Device ${devicename}. Please login to access the application."/>

<ActivationSuccess>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Activate</Name>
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
			<mba:out value="${CONFIRM_MPIN_MESSAGE}" />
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

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Login</Value>
					<Style>FBWrapButton</Style>
					<mba:choose>
					<mba:when test="${USER_TYPE eq '1'}">
					<OnClick>Android_LoginTabRq.xml</OnClick>
					</mba:when>
					<mba:otherwise>
					<OnClick>Android_CorpLoginTabRq.xml</OnClick>
					</mba:otherwise>
					</mba:choose>
				</ok_button>
			</List>			
		</ComboList>
	</ButtonCombo>	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

  <Back>
    <Type>Custom</Type>
    <DataTypeName>CustomBack</DataTypeName>
    <Data>
     <BackRqd>N</BackRqd>
     <ToastMessage>Back disabled</ToastMessage>
    </Data>        
  </Back>

</ActivationSuccess>
