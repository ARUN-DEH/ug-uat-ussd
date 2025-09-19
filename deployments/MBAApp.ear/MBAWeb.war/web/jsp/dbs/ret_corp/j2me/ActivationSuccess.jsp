<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devicename" name="Activation_DeviceName" />
<mba:set var="CONFIRM_MPIN_MESSAGE"
	value="You have been activated successfully for Device ${devicename}. Please login to access the application." />

<ActivationSuccess>

	<%@ include file="CommonHeader.jsp" %>
	
	<!-- HEADER -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
		
			<!-- <List> <__BACK__> <Type>Button</Type> <Value></Value> <Style>btnBack</Style> 
				<ScaleFactor>.2</ScaleFactor> <ValidationEnabled>False</ValidationEnabled> 
				</__BACK__> </List> -->
				
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Activation</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<mba:Help />
			
		</ComboList>
	</Combo1>
	<!-- HEADER! -->
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<message1>
		<Type>Display</Type>
		<Content>
			<mba:out value="${CONFIRM_MPIN_MESSAGE}" />
		</Content>
		<Style>Bodytext</Style>
	</message1>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<ok_button>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<BtnValue>Ok</BtnValue>
		<Value>Ok</Value>
		<OnClick>SignOnRetRq_OTP</OnClick>
	</ok_button>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</ActivationSuccess>