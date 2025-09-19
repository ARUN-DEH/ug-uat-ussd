<%@ include file="CommonInclude.jsp" %>
<mba:cget var="maxActiveDevices" name="MAX_ACTIVE_DEVICES" />
	<mba:set var="MESSAGE_DESCRIPTION1a" value="Activation is allowed only on maximum of " />
	<mba:set var="MESSAGE_DESCRIPTION1b" value="${maxActiveDevices} " />	
	<mba:set var="MESSAGE_DESCRIPTION1c" value="devices." />
	<mba:set var="MESSAGE_DESCRIPTION2"	value="Do you want to deactivate any activated devices to activate this device?" />
<Activation_CapExceeded>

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

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<Text>
		<Type>Display</Type>
		<Content>Activation capacity exceeded</Content>
		<Style>WFMB</Style>
	</Text>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content><mba:out value="${MESSAGE_DESCRIPTION1a}" /></Content>
					<Style>Bodytext</Style>
				</Display>
			</List>
			<List>
				<Display>
					<Type>Display</Type>
					<Content><mba:out value="${MESSAGE_DESCRIPTION1b}" /></Content>
					<Style>Bodytext</Style>
				</Display>
			</List>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>
						<mba:out value="${MESSAGE_DESCRIPTION1c}" /></Content>
					<Style>Bodytext</Style>
				</Display>
			</List>
			</ComboList>
		</Header>
	
	<Header1>
		<Type>Combo</Type>
		<ComboList>
				<Display>
					<Type>Display</Type>
					<Content>
						<mba:out value="${MESSAGE_DESCRIPTION2}" />
					</Content>
					<Style>Bodytext</Style>
				</Display>
			</ComboList>
		</Header1>


	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<ButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>selectButton</Style>
					<OnClick>SignOnRetRq_OTP</OnClick>
				</Cancel>
			</List>

			<List>
				<Space>
					<Type>Space</Type>
					<Value>&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160
					</Value>
				</Space>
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

</Activation_CapExceeded>