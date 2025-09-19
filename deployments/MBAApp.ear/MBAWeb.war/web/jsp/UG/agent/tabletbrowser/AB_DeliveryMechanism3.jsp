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
	
	
	<mba:set var="selected"><fmt:message key="EmailCheckBox"/></mba:set>
	<CheckBox_Email>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<EmailCheckBox> 
					<Type>CheckBox</Type> 
					<DisplayStyle>C</DisplayStyle>
					<Options>
						<Option>
							<mba:if test="${selected eq '1'}">
								<Checked>1</Checked>
							</mba:if>
							<Value>1</Value>
							<Content><fmt:message key="Email"/></Content>
						</Option>
					</Options>
				</EmailCheckBox>
				<Email>
					<Type>Text</Type>
					<Size>50</Size>
					<!-- <Value><mbaParams:value key="Email"/></Value> -->
				</Email> 
			</List>
		</ComboList>
	</CheckBox_Email>
	
	
	<mba:set var="selected"><fmt:message key="SmsCheckBox"/></mba:set>
	<CheckBox_SMS>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>	
				<SmsCheckBox> 
					<Type>CheckBox</Type> 
					<DisplayStyle>C</DisplayStyle>
					<Options>
						<Option>
							<mba:if test="${selected eq '1'}">
								<Checked>1</Checked>
							</mba:if>
							<Value>1</Value>
							<Content><fmt:message key="SMS"/></Content>
						</Option>
					</Options>
				</SmsCheckBox>
				<SMS>
					<Type>Text</Type>
					<Size>10</Size>
					<!-- <Value><mbaParams:value key="SMS"/></Value> -->
				</SMS> 
			</List>	
		</ComboList>				
	</CheckBox_SMS> 
	