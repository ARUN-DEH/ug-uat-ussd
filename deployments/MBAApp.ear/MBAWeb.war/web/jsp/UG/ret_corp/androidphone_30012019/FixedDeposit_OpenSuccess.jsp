<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_OpenSuccess>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Open Fixed Deposit</Name>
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

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
		</ComboList>
	</Combo1>

	<List>
		<Success>
			<Type>CenterDisplay</Type>
			<Content> <mba:out name="SUCCESS_MESSAGE" object="cache" /></Content>
			<Style>FBret_disp11</Style>
	
		</Success>
	</List>
	<c:set var="onlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ONLINE_FLAG']}" />
	 <c:set var="offlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['OFFLINE_FLAG']}" />
	  <c:if test="${onlineflag=='Y'}">
	  	 <c:if test="${offlineflag!='Y'}"> 
	  <c:if test="${requestScope['UI_CACHE_MANAGER'].cache['DEPOSIT_ACCOUNTNO']!=''}">  
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Deposit Account No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<DEPOSITACCOUNTNO>
					<Type>Display</Type>
					 <Content><mba:out name="DEPOSIT_ACCOUNTNO" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</DEPOSITACCOUNTNO>
			</List>
		</ComboList>
	</Combo1>
		
	<Combo2>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Maturity Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<MATURITYAMOUNT>
					<Type>Display</Type>
					 <Content><mba:out name="MATURITY_AMOUNT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</MATURITYAMOUNT>
			</List>
		</ComboList>
	</Combo2>
		
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Maturity Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<MATURITYDATE>
					<Type>Display</Type>
					  <Content><mba:out name="MATURITY_DATE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</MATURITYDATE>
			</List>
		</ComboList>
	</Combo3>
</c:if>
 </c:if> 
 </c:if>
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
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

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
			<ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FBsingleButton</Style>
					<OnClick>Android_ServiceRqs</OnClick>
				</ok_button>
	
			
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


</FixedDeposit_OpenSuccess>