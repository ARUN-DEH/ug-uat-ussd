<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />
<mba:set var="exDev" value="${devices[deviceIDX]}" />

<EditDevice>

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
					<Content>Edit</Content>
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

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<deviceName>
		<Title>Device Name</Title>
		<Type>Text</Type>
		<Size>15</Size>
		<Value>
			<mba:out value="${exDev[1]}" />
		</Value>
		<Style>TextInputBox</Style>
	</deviceName>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<Combo2>
		<Type>combo</Type>
		<Style>TextInputBox</Style>
		<ComboList>	
			<List>
				<_deviceIDtitle>
					<Type>Display</Type>
					<Content>Device ID</Content>
					<Style>TextInputBox</Style>
				</_deviceIDtitle>
			</List>
			<List>
				<_deviceIDvalue>
					<Type>Display</Type>
					<Content>
						<mba:out value="${exDev[2]}" />
					</Content>
					<Style>TextInputBox</Style>
				</_deviceIDvalue>
			</List>
		</ComboList>
	</Combo2>

	<!-- hidden data start -->
	<deviceID>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out value="${exDev[2]}" />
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
		<ComboList>
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>selectButton</Style>
					<OnClick>ManageDevices</OnClick>
				</Cancel>
			</List>
			<List>
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>selectButton</Style>
				</Confirm>

			</List>
		</ComboList>
	</ButtonCombo>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</EditDevice>