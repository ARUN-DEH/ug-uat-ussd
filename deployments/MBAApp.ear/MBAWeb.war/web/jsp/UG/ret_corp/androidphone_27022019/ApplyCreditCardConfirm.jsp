<%@ include file="CommonInclude.jsp" %>
<ApplyCreditCardConfirm>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Apply New Credit Card</Name>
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
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<UNAME>
					<Type>Display</Type>
					<Content><mba:out name="NAME" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</UNAME>
			</List>
		</ComboList>
	</Combo1>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo2>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mailing Address</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<MADDRS>
					<Type>Display</Type>
					<Content><mba:out name="MADDR" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</MADDRS>
			</List>
		</ComboList>
	</Combo2>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date of Birth</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<UDOB>
					<Type>Display</Type>
					<Content><mba:out name="DOB" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</UDOB>
			</List>
		</ComboList>
	</Combo3>
	
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Income Per Month</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<INCOMES>
					<Type>Display</Type>
					<Content><mba:out name="INCOME_DESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</INCOMES>
			</List>
		</ComboList>
	</Combo4>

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
					<Content>Occupation</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<OCCUPATIONS>
					<Type>Display</Type>
					<Content><mba:out name="OCCUPATION_DESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</OCCUPATIONS>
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
					<Content>Type Of Card</Content> 
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<CARDTYPES>
					<Type>Display</Type>
					<Content><mba:out name="CARDTYPE_DESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</CARDTYPES>
			</List>
		</ComboList>
	</Combo6>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	<mba:authorization/>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


<c:set var="online" value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_ONLINE']}" />
<c:set var="offline" value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_OFFLINE']}" />
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>DDcancelButton</Style>
					<OnClick>Android_ServiceRqs</OnClick>
				</Button>
			</List>
			<List>
			<c:if test="${offline=='Y'}">
				<SubmitOFFline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit to RM</Value>
					<Style>DDSubmitButtons</Style>
				</SubmitOFFline>
			</c:if>
			</List>
			<List>
			<c:if test="${online=='Yes'}">	
				<SubmitOnline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit online</Value>
					<Style>DDSubmitButtons</Style>
				</SubmitOnline>
			</c:if>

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
<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1><LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>

</ApplyCreditCardConfirm>
