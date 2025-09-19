<%@ include file="CommonInclude.jsp" %>

<Android_AccountStatement_Cnf>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Account Statement</Name>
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

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>



	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="AccountID" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	

	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Frequency:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="StatementFreq" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Statement Date:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:dateUtil tname="TXN_DATE"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>



	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Dispatch Mode:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Account>
					<Type>Display</Type>
					<Content><mba:out name="Dispatch" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Account>
			</List>
		</ComboList>
	</Combo9>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Email:</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Account>
					<Type>Display</Type>
					<Content><mba:out name="Email" object="cache"/></Content>
					<Style>FBret_disp22</Style>
				</Account>
			</List>
		</ComboList>
	</Combo9>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
<!-- 	<xxxx>
		<Display>
			<Type>Display</Type>
			<Content>Transaction Password</Content>
			<Style>Akh_FBAmount1</Style>
		</Display>
	</xxxx>

	<xxxx>
		<Account>
			<Type>Password</Type>
			<Value></Value>
			<Placeholder></Placeholder>
			<Style>Akh_FBText2</Style>
		</Account>
	</xxxx>-->
	<mba:authorization/>
	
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
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_AccountStatement_main</OnClick>
				</Button>
			</List>
			<List>
				<ButtonConfirm>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>Android_AccountStatement_Success</OnClick>
				</ButtonConfirm>

			</List>

		</ComboList>
	</ButtonCombo>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>


	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
</Android_AccountStatement_Cnf>
