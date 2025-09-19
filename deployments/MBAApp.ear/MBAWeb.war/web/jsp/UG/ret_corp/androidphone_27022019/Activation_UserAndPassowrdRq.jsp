<%@ include file="CommonInclude.jsp" %>

<Activation_UserAndPassowrdRq>
	
	<mba:Help />
	
	<DivDataType>
		<Type>DIVStart</Type>		
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Username</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<CorpId>
						<Type>Text</Type>
						<Value></Value>
						<Style>Actext1</Style>
					</CorpId>
				</xxxx>
			</List>
		</ComboList>
</Combo1>
<lb>
			<Type>LineBreak</Type>
		</lb>

		
	
	<lb>
			<Type>LineBreak</Type>
		</lb>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<SignOnRetCancelRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_LoginTabRq.xml</OnClick>
				</SignOnRetCancelRq>
			</List>
			<List>
				<__AUTHENTICATE__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Activate</Value>
					<Style>FBWrapButton</Style>
				</__AUTHENTICATE__>
			</List>
		</ComboList>
	</ButtonCombo>	
		
	<DivDataType>
			<Type>DIVEnd</Type>
			<Value>DivDataType</Value>
	</DivDataType>
   
   <USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<Language>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</Language>
	
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
	<Back>
	               <Type>Custom</Type>
					<DataTypeName>CustomBack</DataTypeName>
	              <Data>
	                        <BackRqd>Y</BackRqd>
	              </Data>        
    </Back>
</Activation_UserAndPassowrdRq>
