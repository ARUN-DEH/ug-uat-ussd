	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<InfoMethod>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<InfoMethod_lbl1>
					<Type>Display</Type>
					<Content><fmt:message key="Info.Method"/></Content>
					<Style>infoMethodStyle</Style>
				</InfoMethod_lbl1>
			</List>
		</ComboList>
	</InfoMethod>	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>deliveryMechCheckBox</Style>
	</SampleDivStart>
	<mba:set var="selected"><fmt:message key="EmailCheckBox"/></mba:set>
	<CheckBox_Email>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
			<EmailCheckBox>
				<Type>RadioButton</Type>
				<DisplayStyle>C</DisplayStyle>
				<DisplayType>FilteredList</DisplayType>
				<Options>
					<Option>
						<Content><fmt:message key="Email"/></Content>
						<Value>1</Value>
						<mba:if test ="${selected eq '1'}">
						<Checked>1</Checked>
						</mba:if>
					</Option>
					<Option>
						<Content><fmt:message key="SMS"/></Content>
						<Value>2</Value>
						<mba:choose>
							<mba:when test="${selected eq '1'}">
							<Checked>0</Checked>
							</mba:when>
							<mba:otherwise>
							<Checked>1</Checked>
							</mba:otherwise>
						</mba:choose>
					</Option>
				</Options>
			</EmailCheckBox>
				<Email>
					<Type>Text</Type>
					<Size>50</Size>
					<!-- <Value><mbaParams:value key="Email"/></Value> -->
					<PlaceHolder><fmt:message key="BlueCash.BeneficiaryMail"/></PlaceHolder>
				</Email> 
				<IssuerEmail>
					<Type>Text</Type>
					<Size>50</Size>
					<!-- <Value><mbaParams:value key="IssuerEmail"/></Value> -->
					<PlaceHolder><fmt:message key="BlueCash.IssuerMail"/></PlaceHolder>
				</IssuerEmail>
			</List>
		</ComboList>
	</CheckBox_Email>		
 
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>