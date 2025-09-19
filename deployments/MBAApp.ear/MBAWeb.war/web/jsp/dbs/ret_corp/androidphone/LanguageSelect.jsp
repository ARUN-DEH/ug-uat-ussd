<%@ include file="CommonInclude.jsp" %>

<LanguageSelect>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Language</Name>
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

			<Himg3>faq_btn_105.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
						<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Please select preferred language</Content>
									<Style></Style>
								</Display>
						</xxxx>
	
							<Language>
								<Type>Options</Type>
								<Style>LanguageDrop</Style>
								<Options>
										<Option>
											<Content>English</Content>
											<Value>en</Value>
											<Selected>1</Selected>
										</Option>
										<Option>
											<Content>Spanish</Content>
											<Value>es</Value>
											<Selected>0</Selected>
										</Option>
								</Options>
							</Language>

				
				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						<List>
							<LanguageSelect>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Ok</Value>
							<Style>FBsingleButton</Style>
							<OnClick></OnClick>
							</LanguageSelect>
						</List>
				
					</ComboList>
				</ButtonCombo>	 

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	

</LanguageSelect>