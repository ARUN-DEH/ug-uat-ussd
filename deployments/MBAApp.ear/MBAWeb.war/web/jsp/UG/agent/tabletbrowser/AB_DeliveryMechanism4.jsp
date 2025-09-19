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
					<PlaceHolder><fmt:message key="Email.agent1"/></PlaceHolder>
				</Email> 
				<EmailOne>
					<Type>Text</Type>
					<Size>50</Size>
					<!-- <Value><mbaParams:value key="EmailOne"/></Value> -->
					<PlaceHolder><fmt:message key="Email.agent2"/></PlaceHolder>
				</EmailOne>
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
				<!-- 	<Value><mbaParams:value key="SMS"/></Value> -->
					<PlaceHolder><fmt:message key="Mobile.agent1"/></PlaceHolder>
				</SMS> 
				<SMSOne>
					<Type>Text</Type>
					<Size>10</Size>
					<!-- <Value><mbaParams:value key="SMSOne"/></Value> -->
					<PlaceHolder><fmt:message key="Mobile.agent2"/></PlaceHolder>
				</SMSOne>
				 
			</List>	
		</ComboList>				
	</CheckBox_SMS> 
	
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>