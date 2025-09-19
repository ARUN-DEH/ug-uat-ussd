<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />

<mba:set var="exDev" value="${devices[deviceIDX]}" />

<mba:cget var="C_DEACTIVATION" name="C_DEACTIVATION" />

<c:choose>
	<c:when test="${C_DEACTIVATION == 'Y'}">
		<mba:set var="alert1" value="Current device " />
		<mba:set var="alert2" value="${exDev[1]} " />
		<mba:set var="alert3" value="will be deactivated. You will be logged out." />
	</c:when>
	<c:otherwise>
		<mba:set var="alert1" value="Device " />
		<mba:set var="alert2" value="${exDev[1]} " />
		<mba:set var="alert3" value="will be deactivated." />
	</c:otherwise>
</c:choose>

<DeactivateDevice>

	<%@ include file="CommonHeader.jsp" %>
	
	<!-- HEADER -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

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

	<!-- <List> <Help> <Type>Button</Type> <Value>%HELP%</Value> <BtnValue>%HELP%</BtnValue> 
		<Style>%btnhelp%</Style> <ScaleFactor>.2</ScaleFactor> <ValidationEnabled>False</ValidationEnabled> 
		<DisplayType>Submit</DisplayType> </Help> </List> -->
		
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Header>
	<Type>Combo</Type>
		<ComboList>
			<List>
				<message>
					<Type>Display</Type>
					<Content>
						<mba:out value="${alert1}" />
					</Content>
				</message>
			</List>
			<List>
				<message>
					<Type>Display</Type>
					<Content>
						<mba:out value="${alert2}" />
					</Content>
				</message>
			</List>
			<List>
				<message>
					<Type>Display</Type>
					<Content>
						<mba:out value="${alert3}" />
					</Content>
				</message>
			</List>
	</ComboList>
	</Header>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<OnClick>ManageDevices</OnClick>
				</Cancel>
			</List>

			<List>
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Deactivate</Value>
					<Value>Deactivate</Value>
				</Confirm>
			</List>
		</ComboList>
	</ButtonCombo>
<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>DeactivateDevice</Content>
	     </helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</DeactivateDevice>
