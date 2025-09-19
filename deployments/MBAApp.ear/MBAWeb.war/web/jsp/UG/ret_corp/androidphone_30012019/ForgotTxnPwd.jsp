<%@ include file="CommonInclude.jsp" %>
<FPUserId>
	<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>
		

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Forgot Transaction Password</Name>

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
			<mba:Help/>
			<Endflg>EndHere</Endflg>

			<Flg>Y</Flg>


		</Data>

	</HeaderCustom>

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
						<Content>User ID</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<CorpId>
						<Type>Text</Type>
						<Value></Value>
						<Rqd>True</Rqd>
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
	<SubmitRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>FBOKbutton_locate</Style>
	</SubmitRq>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>


	<Back>
            	<Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
           		<Data><BackRqd>Y</BackRqd></Data>        
    </Back>
</FPUserId>