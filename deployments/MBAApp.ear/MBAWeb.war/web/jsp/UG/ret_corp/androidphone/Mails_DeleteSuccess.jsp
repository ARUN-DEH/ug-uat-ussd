<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_DeleteSuccess>

<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>
			<mba:if test="${cm.cache['FOLDER_ID'] eq 'IB'}">Inbox</mba:if>
			<mba:if test="${cm.cache['FOLDER_ID'] eq 'ML'}">Sent</mba:if>
			<mba:if test="${cm.cache['FOLDER_ID'] eq 'TR'}">Trash</mba:if>
			</Name>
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
		<MessageDisplay>
			<Type>CenterDisplay</Type>
			<Content><mba:out name="DELETE_MSG" object="cache"/></Content>
			<Style>FBretDisp1_new</Style>
		</MessageDisplay>
	</List>


	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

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
			<ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBsingleButton</Style>
					<OnClick>
						<mba:if test="${cm.cache['FOLDER_ID'] eq 'IB'}">Mails_Inbox</mba:if>
						<mba:if test="${cm.cache['FOLDER_ID'] eq 'ML'}">Mails_Sent</mba:if>
						<mba:if test="${cm.cache['FOLDER_ID'] eq 'TR'}">Mails_Trash</mba:if>
					</OnClick>
			</ok_button>
	
			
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
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

</Mails_DeleteSuccess>
