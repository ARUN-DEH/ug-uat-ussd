<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />
<mba:set var="exDev" value="${devices[deviceIDX]}" />

	<mba:set var="alert1" value="Device " />
	<mba:set var="alert2" value="${exDev[1]} " />
	<mba:set var="alert3" value="successfully deactivated. Proceed with activation." />

<DeactivateDevice_SuccessActivate>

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
			
			<mba:Help />
			
		</ComboList>
	</Combo1>
	<!-- HEADER! -->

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
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Ok</Value>
	</Confirm>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</DeactivateDevice_SuccessActivate>