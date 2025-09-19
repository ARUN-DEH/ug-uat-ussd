<%@ include file="CommonInclude.jsp" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<mba:cget name="EXISTING_DEVICE" var="exDev" />
<mba:cget name="CLIENT_ID" var="cdeviceID" />
<mba:cget name="DEVICE_TYPE" var="dtype" />
<mba:cget name="User-Agent" var="userAgent" />

<c:if test="${fn:containsIgnoreCase(userAgent, 'blackberry')}">
   <mba:set value="BlackBerry" var="dtype" />
</c:if>

<SetMPINRq>

	<%@ include file="CommonHeader.jsp" %>

	<!-- HEADER -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Activation</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help />

		</ComboList>
	</Combo1>
	<!-- HEADER! -->

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<message>
		<Type>Display</Type>
		<Content>Please set MPIN and Device Name.</Content>
	</message>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<New_MPIN>
		<Type>Password</Type>
		<Title>New MPIN</Title>
		<Value></Value>
		<Size></Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>	
	</New_MPIN>
	<StrengthIndicator>
		<Type word-wrap="True">Combo</Type>
		<ComboList>
		<List>
			<IndText1>
				<Type>Display</Type>
				<Content>MPIN Strength:</Content>
				<Style>displayBlockStyle</Style>
			</IndText1>			
		</List>		
		<List>
			<IndBlock11>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock11>
			<IndBlock12>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock12>
		</List>
		<List>
			<IndBlock13>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock13>	
			<IndBlock14>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock14>
		</List>
		<List>			
			<IndBlock15>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock15>
			<IndBlock16>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock16>

		</List>
		<List>
			<IndBlock17>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock17>
			<IndBlock18>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock18>
		</List>
		<List>
			<IndBlock19>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock19>
			<IndBlock110>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock110>
		</List>
		</ComboList>
		<Style>clsStyle</Style>
	</StrengthIndicator>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Confirm_MPIN>
		<Type>Password</Type>
		<Title>Confirm New MPIN</Title>
		<Value></Value>
		<Size></Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</Confirm_MPIN>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<!-- SUMD -->
	<Activation_DeviceName>
		<Type>Text</Type>
		<Size>15</Size>
		<Title>Device Name</Title>

		<c:choose>
			<c:when test="${exDev != null}">
				<Value>
					<mba:out value="${exDev[1]}" />
				</Value>
			</c:when>
			<c:otherwise>
				<Value>
					<mba:out value="${dtype}" />_<mba:out value="${cdeviceID}" />
				</Value>
			</c:otherwise>
		</c:choose>

		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</Activation_DeviceName>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo2>
		<Type>combo</Type>
		<Style>TextInputBox</Style>
		<ComboList>	
			<List>
				<_deviceIDtitle>
					<Type>Display</Type>
					<Content>Device ID</Content>
					<Style>TextInputBox</Style>
				</_deviceIDtitle>
			</List>
			<List>
				<_deviceIDvalue>
					<Type>Display</Type>
		<Content>
						<mba:out value="${cdeviceID}" />
		</Content>
					<Style>TextInputBox</Style>
				</_deviceIDvalue>
			</List>
		</ComboList>
	</Combo2>
			
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<!-- SUMD! -->

	<Set_MPIN>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Next</BtnValue>
		<Value>Next</Value>
	</Set_MPIN>
	
	
	
	<MPINRULES_CUSTOM>
			<Type>Custom</Type>
			<Data>
				<Content><mba:out name="MIN_LENGTH_OF_MPIN" object="cache"/></Content>
				<Content><mba:out name="MAX_LENGTH_OF_MPIN" object="cache"/></Content>
				<Content><mba:out name="MPIN_SPECIAL_CHAR_MANDATORY" object="cache"/></Content>
				<Content><mba:out name="MPIN_SPECIAL_CHARSET" object="cache"/></Content>
				<Content><mba:out name="MPINDIGITMAND" object="cache"/></Content>
				<Content><mba:out name="MPIN_NUM_CHARACTERS_EXCLUDE" object="cache"/></Content>
				<Content><mba:out name="MPINALPHAMAND" object="cache"/></Content>
				<Content><mba:out name="MPIN_CHARACTERS_CASE_TYPE" object="cache"/></Content>
				<Content><mba:out name="MPIN_ALPHA_CHARACTERS_EXCLUDE" object="cache"/></Content>
				<Content><mba:out name="MPINFOURCHARMAND" object="cache"/></Content>
				<Content><mba:out name="RET_MAX_MPIN_IN_HISTORY" object="cache"/></Content>
			</Data>
	</MPINRULES_CUSTOM>
	<PWD_STRENGTH_RULES_CUSTOM>
		<Type>Custom</Type>
		<DataTypeName>PWD_STRENGTH_RULES_CUSTOM</DataTypeName>
		<Data>
			<Content><mba:out name="WEAK_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="FAIR_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="STRONG_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="VSTRONG_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/></Content>
		</Data>
	</PWD_STRENGTH_RULES_CUSTOM>
	<PWD_STRENGTH_INDICATOR>
                <Type>Custom</Type>
        <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
        <Data>
           <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
        </Data>
	</PWD_STRENGTH_INDICATOR>


	<!-- SUMD -->
	<License_Data>
		<Type>Custom</Type>
		<Data>
			<Content>
				<mba:out name="LICENSE_USERID" object="cache" />
			</Content>
			<Content>
				<mba:out name="LICENSE_CLIENTID" object="cache" />
			</Content>
			<Content>
				<mba:out name="LICENSE_SEED" object="cache" />
			</Content>
		</Data>
	</License_Data>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
	<!-- SUMD! -->
</SetMPINRq>
