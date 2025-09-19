<%@ include file="CommonInclude.jsp" %>
<Android_StatusOfRequest_Cnf>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Status Of Requests</Name>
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
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>
<!--<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<Combo1>
		<Type>Combo</Type>
		<Style>FBConfirmationCombo</Style>
		<ComboList>
		</ComboList>
	</Combo1>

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
		
	--><DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>Jan_TableHead</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content>Date</Content>
							<Style>test4</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Ref. ID</Content>
							<Style>test4</Style>
						</SimpleDispCol>
					</List>
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content>Description</Content>
							<Style>test4</Style>

						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Status</Content>
							<Style>test4</Style>
						</SimpleDispCol1>
					</List>
					

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	
	<mba:forEach items="${ValueObject1}" var="servicerequest" >
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBWhite</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.requestDate}"/></Content>
							<Style>Column11</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.referenceId}"/></Content>
							<Style>Column11</Style>
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.reqDesc}"/></Content>
							<Style>Column11</Style>
						</SimpleDispCol>
					</List>

					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content><mba:out value="${servicerequest.requestStatus}"/></Content>
							<Style>Column11</Style>

						</MultiLingCol>
					</List>
				

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	</mba:forEach>
	
		<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>	


	

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonConfirm>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Make Another Request</Value>
					<!-- <Style>FB_myFBSubmit</Style> -->
					<Style>FBretOKbutton_Left</Style>
					<OnClick>Android_Status_Req</OnClick>

				</ButtonConfirm>
			</List>
			<List>
				<ButtonOk>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>Android_ServiceRqs</OnClick>
					
				</ButtonOk>

			</List>
		</ComboList>
	</ButtonCombo>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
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

</Android_StatusOfRequest_Cnf>