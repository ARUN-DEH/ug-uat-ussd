<%@ include file="CommonInclude.jsp" %>
<Android_DashboardPageUSERPWD>
<tTabTemplates>removetTab</tTabTemplates>
	<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>
			<Name>Dashboard</Name>
			<HeadIndicator>Head</HeadIndicator>
			<Content></Content>
			<WelcomeNote><mba:out object="context" name="USER_PRINCIPAL"/></WelcomeNote>

			<Head_Content3><mba:out object="cache" name="LAST_LOGIN_TIME" scope="session"/></Head_Content3>
			<Dummy1>dummy</Dummy1>
			<Dummy2>dummy</Dummy2>
			<Icon1>alertson_normal.png</Icon1>

			<Link1>NoPageLink</Link1>


			<Icon2>statistics_normal.png</Icon2>

			<Link2>NoPageLink</Link2>


			<Icon3>sale_normal.png</Icon3>

			<Link3>NoPageLink </Link3>


			<Icon4>favourite_normal.png</Icon4>

			<Link4>NoPageLink</Link4>


			<Icon5>preferences_normal.png</Icon5>

			<Link5>NoPageLink</Link5>


			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>


			<Himg3>faq_btn.png</Himg3>

			<Hlink3>NoPageLink</Hlink3>
			 <Endflg>EndHere</Endflg>
             <Flg>N</Flg>

		</Data>

	</HeaderCustom>
	
	<lb>

		<Type>LineBreak</Type>
	</lb>

	<Dashboard>
		<Type>Custom</Type>
		<DataTypeName>FBDashboard</DataTypeName>
		<Data>
			<mba:menuDisplay page = "Dashboard"/>
		</Data>
	</Dashboard>

    <ADAPTIVE_AUTH_DEVICE_ID>
		<Type>Custom</Type>
		<DataTypeName>ADAPTIVE_AUTH_DEVICE_ID</DataTypeName>
		<Data>
		<Content>8956</Content>
		</Data>
	</ADAPTIVE_AUTH_DEVICE_ID>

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
</Android_DashboardPageUSERPWD>