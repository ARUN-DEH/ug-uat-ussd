<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />
<mba:set var="exDev" value="${devices[deviceIDX]}" />

<EditDevice>
	
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Edit</Name>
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
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Text>
         <Type>Display</Type>
         <Content>Update device details</Content>
         <Style>centerParaDis</Style>
   	</Text>   
                  
   	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>Device Name</Content>
					<Style>Display_Act1</Style>
				</Display>
			</List>

			<List>
				<deviceName>
					<Type>Text</Type>
					<Size>15</Size>
					<Value>
						<mba:out value="${exDev[1]}" />
					</Value>
					<Style>Actext3</Style>
				</deviceName>
			</List>
		</ComboList>
	</Combo1>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Device ID</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>

			<_deviceID>
				<Type>Display</Type>
				<Content>
					<mba:out value="${exDev[2]}" />
				</Content>
				<Style>Display_Act1</Style>
			</_deviceID>

		</ComboList>
	</Combo1>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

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
		<Style>FBretbuttonCombostyle</Style>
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
					<Value>Submit</Value>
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
</EditDevice>