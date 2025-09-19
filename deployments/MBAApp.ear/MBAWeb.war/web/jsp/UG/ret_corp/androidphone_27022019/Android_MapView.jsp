<%@ include file="CommonInclude.jsp" %>
<Android_MapView>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Location Search</Name>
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

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

	<PointOfInterests>
		<Type>MapView</Type>
		<Service>POI</Service>
		<mba:set var="selectedATMBranch" value="${ValueObject6}"></mba:set>
		<myPoint>
			<Type>pLatlong</Type>
			<Content><mba:out value="${selectedATMBranch.MLatitude}"/>,<mba:out value="${selectedATMBranch.MLongitude}"/></Content>
			 <Description><mba:out value="${selectedATMBranch.MArea}"/>,<mba:out value="${selectedATMBranch.MCity}"/>,<mba:out value="${selectedATMBranch.MState}"/></Description>
			<ShowPin>True</ShowPin>
		</myPoint>
	</PointOfInterests>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_MapView>