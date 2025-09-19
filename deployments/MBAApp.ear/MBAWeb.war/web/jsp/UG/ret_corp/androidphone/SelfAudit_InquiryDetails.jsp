<%@ include file="CommonInclude.jsp" %>
<SelfAudit_InquiryDetails>

<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Self Audit</Name>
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

			<mba:favorite/>
			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<mba:choose>
	<mba:when test="${empty(SelfAuditObject1)}">
	<Display>
			<Type>CenterDisplay</Type>
			<Content>No Activities performed</Content>
		</Display>
	</mba:when>
				<mba:otherwise>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<mba:forEach items="${SelfAuditObject1}" var="selfaudit" varStatus="position">
	
	<DATE_LIST_VALUE>
		<Type>Display</Type>
		<Content><mba:out value="${selfaudit.key}"/></Content>
		<Style>FBret_disp2_SelfAuditDate</Style>
	</DATE_LIST_VALUE>
	<mba:forEach items="${selfaudit.value}" var="selfauditrecord" varStatus="position">
	<TIME_LIST_VALUE>
		<Type>Display</Type>
		<Content><mba:out value="${selfauditrecord.actTime}"/></Content>
		<Style>FBret_disp2_SelfAuditDet</Style>
	</TIME_LIST_VALUE>
	
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>
	
	<!--<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBTransactionDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	--><Rec1>
		  <DESC_LIST>
				<Type>Combo</Type>
				<Style>FBretHorizontalAlign1</Style>
				<ComboList>
					<List>
						<DESC_LIST>
							<Type>Display</Type>
							<Content>Description:</Content>
							<Style>FBret_disp2_SelfAuditDet</Style>
						</DESC_LIST>
						<DESC_LIST_VALUE>
							<Type>Display</Type>
							<Content><mba:out value="${selfauditrecord.actDesc}"/></Content>
							<Style>FBret_disp2_SelfAuditLabel</Style>
						</DESC_LIST_VALUE>
					</List>
				</ComboList>
			</DESC_LIST>

			<DATA_LIST>
				<Type>Combo</Type>
				<Style>FBretHorizontalAlign1</Style>
				<ComboList>
					<List>
						<DATA_LIST>
							<Type>Display</Type>
							<Content>Data recorded:</Content>
							<Style>FBret_disp2_SelfAuditDet</Style>
						</DATA_LIST>
						<DATA_LIST_VALUE>
							<Type>Display</Type>
							<Content><mba:out value="${selfauditrecord.recData}"/></Content>
							<Style>FBret_disp2_SelfAuditLabel</Style>
						</DATA_LIST_VALUE>
					</List>
				</ComboList>
			</DATA_LIST>
			
			<!--<CHANNEL_LIST>
				<Type>Combo</Type>
				<Style>FBretHorizontalAlign</Style>
				<ComboList>
					<List>
						<CHANNEL_LIST>
							<Type>Display</Type>
							<Content>Channel:</Content>
							<Style>FBret_disp1</Style>
						</CHANNEL_LIST>
						<CHANNEL_LIST_VALUE>
							<Type>Display</Type>
							<Content><mba:out value="${selfauditrecord.accessChannelList}"/></Content>
							<Style>FBret_disp2_SelfAuditLabel</Style>
						</CHANNEL_LIST_VALUE>
					</List>
				</ComboList>
			</CHANNEL_LIST>
		
	--></Rec1>
	<!--<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
	--></mba:forEach>		
	</mba:forEach>		
</mba:otherwise>
</mba:choose>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBWrapButton</Style>
					<mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
            		 	<OnClick>Android_MorePage</OnClick>
           	 			</mba:when>
            			<mba:otherwise>
            		 	<OnClick>Android_MorePageUserPwd</OnClick>
            			</mba:otherwise>
           	 		</mba:choose>
					
				</ok_button>
			</List>
			
		</ComboList>
	</ButtonCombo>	
	

	<menuId>
		<Type>HiddenDisplay</Type>
		<Content>AUDITDET</Content>
	</menuId>


	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
	
	
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</SelfAudit_InquiryDetails>