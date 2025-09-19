<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />

<mba:set var="exDev" value="${devices[deviceIDX]}" />
<mba:set var="alert" value="Device ${exDev[1]} successfully deactivated." />

<DeactivateDevice_Success>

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
					<Content>Deactivate</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
			
			<mba:Help />
			
		</ComboList>
	</Combo1>
	<!-- HEADER! -->

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<message>
		<Type>Display</Type>
		<Content>
			<mba:out value="${alert}" />
		</Content>
		<Style>Bodytext</Style>
	</message>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>DeactivateDevice_Success</Content>
	     </helpPage>
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<BtnValue>Ok</BtnValue>
		<Value>Ok</Value>
		<OnClick>ManageDevices</OnClick>
	</Confirm>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</DeactivateDevice_Success>