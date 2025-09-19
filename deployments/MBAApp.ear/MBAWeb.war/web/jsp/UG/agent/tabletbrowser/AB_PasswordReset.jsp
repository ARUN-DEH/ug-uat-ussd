<%@ include file="AB_IncludeImports.jsp"%>
<AB_PasswordReset>
<head><Type>HTML</Type>
<Content>
<![CDATA[
<style>
body {
	background: #2A414F;
}
</style>
]]>
</Content>
</head>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>logindiv</Style>
	</SampleDivStart>
	<Combo1>
		<LoginHeader>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Step1>
						<Type>Image</Type>
						<ImgSrc>finacle_logo_0.png</ImgSrc>
					</Step1>
					<Step3>
						<Type>Image</Type>
						<ImgSrc>pipe.png</ImgSrc>
						<Style>pipeStyle</Style>
					</Step3>
					<Step4>
						<Type>Display</Type>
						<Content>Agent Banking</Content>
						<Style>colorStyle</Style>
					</Step4>
				</List>
			</ComboList>
		</LoginHeader>
			<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
		<%@ include file="AB_Error.jsp"%>
		<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>loginSec</Style>
		</SampleDivStart>
		<Fields1>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<OldMPin>
						<Type>Password</Type>
						<PlaceHolder><fmt:message key="MyProfile.Old.PIN"/></PlaceHolder>
						<Size>5</Size>
					</OldMPin>
				</List>
			</ComboList>
			<Style></Style>
		</Fields1>
		<Fields2>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<NewMPin>
						<Type>Password</Type>
						<PlaceHolder><fmt:message key="MyProfile.New.PIN"/></PlaceHolder>
						<Size>5</Size>
					</NewMPin>
				</List>
			</ComboList>
		</Fields2>
		<Fields3>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<ReEnterNewMPin>
						<Type>Password</Type>
						<PlaceHolder><fmt:message key="MyProfile.Re.-.enter.new.PIN"/></PlaceHolder>
						<Size>5</Size>
					</ReEnterNewMPin>
				</List>
			</ComboList>
		</Fields3>
		<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
		</Line1>
		<Ok>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value><fmt:message key="Button.Change"/></Value>
			<Style>continueButton</Style>
		</Ok>
		</Combo1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
</AB_PasswordReset>
