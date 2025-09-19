<%@ page contentType="text/xml" %> 
<%

	String errorCode = request.getParameter("errorCode");
	String channel = request.getParameter("Channel");
%>

<Viewcontainer id="mconnectErrorPanelTablet" bgcolor="#000000" supportedorientation="all" tabchildview="false">
	<Panel id="panel1" layout="vertical" height="100%" width="100%" vscrollable="true" top="0" left="0" sepspacing="0">

		<Panel id="panel1" layout="vertical" height="20%" width="100%" border="1" sepspacing="20">
				<Image imagesrc="mConnect.jpg" id="image1" halign="center" valign="top"
					alt="mConnect" umeenabled="false"/>
		</Panel>
	    
		<Panel id="panel1" layout="vertical" top="22%" height="60%" width="100%" border="1" sepspacing="20">
			<Label id="label1" fontcolor="#ffffff" width="100%" valign="top"
				halign="center">
				Error Code :<%=errorCode %>
		Dear user, Unexpected error occurred, please try again later. If the
		problem persists contact the administrator.
		
			</Label>
		</Panel>
		<Panel id="panel1" top="80%" height="20%" width="100%" border="1" sepspacing="20" layout="">
		<%
		if(channel != null && (channel.equals("androidtab")|| channel.equals("iostab") || channel.equals("WP"))){

		%>
			<Button id="back" type="button" value="BACK" halign="left" valign="middle" left="20">BACK
			    <Events>
			    	<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			<Button id="close" type="button" value="CLOSE APP" halign="right" valign="middle" right="20">CLOSE APP
				<Events>
				    <Event type="click" action="clearstack"/>
				</Events>
		    </Button>
		<%
		} else {
		%>
			<Button id="back" type="button" value="BACK" marginleft="20" halign="left" valign="middle">BACK
			    <Events>
			    	<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
		<%
		}
		%>	
		</Panel>
	</Panel>
</Viewcontainer>