<%@ include file="CommonInclude.jsp" %>
<FPSetPasswordSuccess>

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


			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>
			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>




			<Endflg>EndHere</Endflg>

			<Flg>N</Flg>


		</Data>

	</HeaderCustom>

<DivDataType>
		<Type>DIVStart</Type>		
		<Style>myfbSearchTransactiondiv_v4</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
		<Combo1>
		<Type>Combo</Type>
		<Style>Act_MessageDisplay</Style>
		<ComboList>
		</ComboList>
	</Combo1>

	<lb>
		<Type>LineBreak</Type>
	</lb>

		

			<List>
				<Display>
					<Type>CenterDisplay</Type>
					<Content><mba:out name="SUCCESS_MSG" object="cache"/></Content>
					<Style>FBretDisp1_new</Style>
				</Display>
			</List>
	
	
		
	<DivDataType>
			<Type>DIVEnd</Type>
			<Value>DivDataType</Value>
	</DivDataType>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FBWrapButton</Style>
					<mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
            		<OnClick>Android_LoginTabRq.xml</OnClick>
           	 	</mba:when>
            	<mba:otherwise>
            		<OnClick>Android_CorpLoginTabRq.xml</OnClick>
            	</mba:otherwise>
            </mba:choose>
				</ok_button>
			</List>
			
		</ComboList>
	</ButtonCombo>	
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
</FPSetPasswordSuccess>
