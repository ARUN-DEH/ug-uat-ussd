<%@ include file="CommonInclude.jsp" %>
<Android_DeactivateUser_Success>
<tTabTemplates>removetTab</tTabTemplates>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>De-Activate Mobile Banking App</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>NA</Icon1>
			<Link1>NA</Link1>

			<Icon2>NA</Icon2>
			<Link2>NA </Link2>

			<Icon3>NA</Icon3>
			<Link3>NA </Link3>

			<Icon4>NA</Icon4>
			<Link4>NA</Link4>

			<Icon5>NA</Icon5>
			<Link5>NA</Link5>

			<Himg1>NA</Himg1>
			<Hlink1>NA</Hlink1>


			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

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


		<Combo1>
		<Type>Combo</Type>
		<Style>Act_MessageDisplay</Style>
		<ComboList>
		</ComboList>
	</Combo1>
			
			<List>
				<Display>
					<Type>CenterDisplay</Type>
					<Content><mba:out name="MESSAGE_DESCRIPTION" object="cache"/></Content>
					<Style>FBretDisp1_new</Style>
				</Display>
			</List>
			
		
	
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
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FBGobuttonAcc</Style>	
					<OnClick>Android_LoginTabRq.xml</OnClick>				
				</Button>
			</List>
		</ComboList>
	</ButtonCombo>	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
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
</Android_DeactivateUser_Success>